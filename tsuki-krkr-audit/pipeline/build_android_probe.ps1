param([string]$Task = 'assembleDebug', [switch]$FreshPackage)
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
$env:GRADLE_OPTS = '-Dhttp.proxyHost=127.0.0.1 -Dhttp.proxyPort=7890 -Dhttps.proxyHost=127.0.0.1 -Dhttps.proxyPort=7890 -Dorg.gradle.daemon=false'
$env:HTTPS_PROXY = 'http://127.0.0.1:7890'
$env:HTTP_PROXY = 'http://127.0.0.1:7890'
$taskMingw = 'E:\app\i686-16.1.0-release-mcf-dwarf-ucrt-rt_v14-rev1\mingw32\bin'
$env:PATH = "$taskJdk\bin;$taskMingw;$env:PATH"
$taskRoot = Split-Path -Parent $PSScriptRoot
& py -3.14 -X utf8 (Join-Path $PSScriptRoot 'stage_android_probe.py') --require-host-checks
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
& py -3.14 (Join-Path $PSScriptRoot 'prepare_android_build.py')
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
if ($FreshPackage) {
    $taskAppBuild = [IO.Path]::GetFullPath((Join-Path $taskTools 'probe\build\android\app'))
    $taskRetiredBase = [IO.Path]::GetFullPath((Join-Path $taskTools 'retired-package'))
    $taskRetired = Join-Path $taskRetiredBase ([Guid]::NewGuid().ToString('N'))
    foreach ($taskRelative in @('intermediates\incremental\packageDebug', 'outputs\apk\debug')) {
        $taskSource = [IO.Path]::GetFullPath((Join-Path $taskAppBuild $taskRelative))
        $taskDestination = [IO.Path]::GetFullPath((Join-Path $taskRetired $taskRelative))
        if (-not $taskSource.StartsWith($taskAppBuild+'\') -or -not $taskDestination.StartsWith($taskRetiredBase+'\')) {
            throw 'Package retirement target escaped the isolated build directories'
        }
        if (Test-Path -LiteralPath $taskSource) {
            $taskResolvedSource = (Resolve-Path -LiteralPath $taskSource).Path
            if (-not $taskResolvedSource.StartsWith($taskAppBuild+'\')) { throw 'Resolved package path escaped build' }
            New-Item -ItemType Directory -Path (Split-Path -Parent $taskDestination) -Force | Out-Null
            Move-Item -LiteralPath $taskResolvedSource -Destination $taskDestination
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
