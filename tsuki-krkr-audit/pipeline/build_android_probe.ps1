param([string]$Task = 'assembleDebug', [switch]$FreshPackage, [switch]$SkipContentStage,
      [string]$PwshPath = '', [string]$Proxy = '')
$ErrorActionPreference = 'Stop'
$taskTools = 'D:\Dev\TsukiAndroid'
$taskJdk = Join-Path $taskTools 'jdk\jdk-21.0.13+9'
$env:JAVA_HOME = $taskJdk
$env:ANDROID_HOME = Join-Path $taskTools 'sdk'
$env:ANDROID_SDK_ROOT = $env:ANDROID_HOME
$env:ANDROID_NDK_HOME = Join-Path $taskTools 'sdk\ndk\28.2.13676358'
$env:VCPKG_ROOT = Join-Path $taskTools 'vcpkg'
$env:VCPKG_DISABLE_METRICS = '1'
$env:VCPKG_MAX_CONCURRENCY = '8'
$env:VCPKG_DEFAULT_HOST_TRIPLET = 'x86-mingw-static'
$env:CMAKE_BUILD_PARALLEL_LEVEL = '8'
$env:KRKRZ_BASE = $taskTools
$env:PROJECT_DIR = Join-Path $taskTools 'probe'
$env:GRADLE_USER_HOME = Join-Path $taskTools 'gradle-cache'
$env:GRADLE_OPTS = '-Dorg.gradle.daemon=false'
if ($Proxy -ne '') {
    $env:HTTPS_PROXY = $Proxy
    $env:HTTP_PROXY = $Proxy
    $proxyUri = [Uri]$Proxy
    $env:GRADLE_OPTS = "-Dhttp.proxyHost=$($proxyUri.Host) -Dhttp.proxyPort=$($proxyUri.Port) -Dhttps.proxyHost=$($proxyUri.Host) -Dhttps.proxyPort=$($proxyUri.Port) -Dorg.gradle.daemon=false"
}
$taskMingw = 'E:\app\i686-16.1.0-release-mcf-dwarf-ucrt-rt_v14-rev1\mingw32\bin'
if ($PwshPath -eq '') {
    $taskPwshCommand = Get-Command pwsh -ErrorAction SilentlyContinue
    if ($taskPwshCommand -ne $null) {
        $PwshPath = $taskPwshCommand.Source
    } else {
        $taskCandidates = @(
            'C:\Program Files\PowerShell\7\pwsh.exe',
            (Get-ChildItem 'C:\Program Files\WindowsApps' -Directory -Filter 'OpenAI.CodexPrimaryRuntime*' -ErrorAction SilentlyContinue |
                ForEach-Object { Join-Path $_.FullName 'dependencies\native\powershell\pwsh.exe' })
        ) | Where-Object { $_ -ne $null -and (Test-Path -LiteralPath $_) }
        if ($taskCandidates.Count -gt 0) { $PwshPath = $taskCandidates[0] }
    }
}
$taskPwsh = $PwshPath
if ($taskPwsh -eq '') { throw 'PowerShell Core (pwsh 7.6.9) not found; pass -PwshPath <full path>' }
if (-not (Test-Path -LiteralPath $taskPwsh)) { throw "PowerShell Core not found: $taskPwsh" }
$taskPwshVersion = & $taskPwsh --version
if ($LASTEXITCODE -ne 0) { throw "PowerShell Core version check failed: $taskPwsh" }
Write-Host "Build PowerShell: $taskPwsh ($taskPwshVersion)"
$env:PATH = "$(Split-Path -Parent $taskPwsh);$taskJdk\bin;$taskMingw;$env:PATH"
$taskOldAsset = $env:X_VCPKG_ASSET_SOURCES
try {
    $env:X_VCPKG_ASSET_SOURCES = 'clear;x-block-origin'
    & (Join-Path $env:VCPKG_ROOT 'vcpkg.exe') fetch powershell-core --debug
    if ($LASTEXITCODE -ne 0) { throw "vcpkg PowerShell discovery failed with $LASTEXITCODE" }
} finally {
    if ($taskOldAsset -eq $null) { Remove-Item Env:X_VCPKG_ASSET_SOURCES -ErrorAction SilentlyContinue }
    else { $env:X_VCPKG_ASSET_SOURCES = $taskOldAsset }
}
$taskRoot = Split-Path -Parent $PSScriptRoot
$taskScope = Get-Content -LiteralPath (Join-Path $taskRoot 'android\probe\content-scope.json') -Raw -Encoding UTF8 | ConvertFrom-Json
$taskStager = if ($taskScope.kind -eq 'full-content') { 'stage_full_content.py' } else { 'stage_android_probe.py' }
if (-not $SkipContentStage) {
    & py -3.14 -X utf8 (Join-Path $PSScriptRoot $taskStager) --require-host-checks
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
}
& py -3.14 (Join-Path $PSScriptRoot 'prepare_android_build.py')
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
if ($FreshPackage) {
    $taskAppBuild = [IO.Path]::GetFullPath((Join-Path $taskTools 'probe\build\android\app'))
    foreach ($taskRelative in @('intermediates\incremental\packageDebug', 'outputs\apk\debug')) {
        $taskSource = [IO.Path]::GetFullPath((Join-Path $taskAppBuild $taskRelative))
        if (-not $taskSource.StartsWith($taskAppBuild+'\')) {
            throw 'Package retirement target escaped the isolated build directories'
        }
        if (Test-Path -LiteralPath $taskSource) {
            $taskResolvedSource = (Resolve-Path -LiteralPath $taskSource).Path
            if (-not $taskResolvedSource.StartsWith($taskAppBuild+'\')) { throw 'Resolved package path escaped build' }
            # Reproducible Gradle packaging output; never archive another GB
            # on every test build. Resolved paths were checked above.
            Remove-Item -LiteralPath $taskResolvedSource -Recurse -Force
        }
    }
}
Push-Location (Join-Path $taskTools 'krkrz_android')
try {
    & .\gradlew.bat $Task --console=plain --stacktrace --max-workers=4
    exit $LASTEXITCODE
} finally {
    Pop-Location
}
