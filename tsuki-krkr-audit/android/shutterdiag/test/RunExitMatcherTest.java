import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

import jp.wamsoft.krkrz.shutterdiag.LogcatFilter;
import jp.wamsoft.krkrz.shutterdiag.RunBinding;
import jp.wamsoft.krkrz.shutterdiag.RunExitMatcher;

/**
 * R008 pure-Java regression for the two new rules.
 *
 * Compile/run with a plain JDK (no Android classes):
 *   javac -encoding UTF-8 -d build/test \
 *     android/shutterdiag/java/jp/wamsoft/krkrz/shutterdiag/RunExitMatcher.java \
 *     android/shutterdiag/java/jp/wamsoft/krkrz/shutterdiag/RunBinding.java \
 *     android/shutterdiag/test/RunExitMatcherTest.java
 *   java -cp build/test RunExitMatcherTest
 */
public final class RunExitMatcherTest {
    private static int checks = 0;

    private static void check(boolean condition, String message) {
        checks++;
        if (!condition) {
            throw new AssertionError("FAIL: " + message);
        }
    }

    private static RunExitMatcher.ExitRecord exit(long ts, int reason, int status, String name) {
        return new RunExitMatcher.ExitRecord(ts, reason, status, name, "org.tsukiotome.shutterdiag");
    }

    private static void testRealXiaomi14History() {
        // Exact run-request times and ApplicationExitInfo timestamps from the
        // reviewed R007 Xiaomi14 export (read-only evidence).
        long oldRunStart = 1795653511000L;   // 2026-11-26T08:38:31+08:00
        long newRunStart = 1795672657000L;   // 2026-11-26T13:57:37+08:00
        long observedAt = 1795672832000L;    // export observation, 14:00:32+08:00
        List<RunExitMatcher.RunWindow> runs = Arrays.asList(
                new RunExitMatcher.RunWindow("20261126-083831", oldRunStart),
                new RunExitMatcher.RunWindow("20261126-135737", newRunStart));
        List<RunExitMatcher.ExitRecord> exits = Arrays.asList(
                exit(1795672781423L, 1, 0, "EXIT_SELF"),       // 13:59:41.423
                exit(1795655500674L, 10, 0, "USER_REQUESTED"), // 09:11:40.674
                exit(1795653687005L, 10, 0, "USER_REQUESTED"), // 08:41:27.005
                exit(1795653663967L, 10, 0, "USER_REQUESTED"), // 08:41:03.967
                exit(1795653576609L, 1, 0, "EXIT_SELF"),       // 08:39:37.609
                exit(1795653507645L, 10, 0, "USER_REQUESTED"), // 08:38:27.645 PRE-REQUEST
                exit(1795653494317L, 10, 0, "USER_REQUESTED"));// 08:38:14.317 PRE-REQUEST
        RunExitMatcher.Match match = RunExitMatcher.assign(runs, exits, observedAt);
        RunExitMatcher.ExitRecord oldAssigned = match.forRun("20261126-083831");
        RunExitMatcher.ExitRecord newAssigned = match.forRun("20261126-135737");
        check(oldAssigned != null && oldAssigned.timestampMs == 1795653576609L,
                "old run must get its real EXIT_SELF at 08:39:37, not a pre-request exit");
        check(newAssigned != null && newAssigned.timestampMs == 1795672781423L,
                "new run must keep the reviewed 13:59:41 EXIT_SELF");
        check(match.candidateCounts.get("20261126-083831") == 4,
                "old window must expose 4 candidates (one real, three extra)");
        check(match.candidateCounts.get("20261126-135737") == 1,
                "new window must expose exactly one candidate");
        Set<Long> assignedTimestamps = new HashSet<>();
        for (RunExitMatcher.ExitRecord item : match.assigned.values()) {
            check(assignedTimestamps.add(item.timestampMs), "an exit was assigned twice");
        }
        for (RunExitMatcher.ExitRecord item : match.assigned.values()) {
            check(item.timestampMs >= oldRunStart, "assigned an exit from before the first request");
        }
        check(match.unassigned.contains(exits.get(5)),
                "pre-request exit 08:38:27 must stay unassigned");
        check("before_first_request".equals(match.unassignedReasons.get(exits.get(5))),
                "pre-request exit reason must be before_first_request");
        check(match.unassigned.contains(exits.get(1)),
                "extra in-window exit 09:11:40 must not be consumed by the old run");
    }

    private static void testDuplicateTimestampSingleUse() {
        long start = 1000L;
        List<RunExitMatcher.RunWindow> runs = Arrays.asList(
                new RunExitMatcher.RunWindow("a", start),
                new RunExitMatcher.RunWindow("b", start + 100));
        List<RunExitMatcher.ExitRecord> exits = Arrays.asList(
                exit(start + 10, 1, 0, "EXIT_SELF"),
                exit(start + 10, 1, 0, "EXIT_SELF"));
        RunExitMatcher.Match match = RunExitMatcher.assign(runs, exits, start + 200);
        check(match.assigned.size() == 1, "one of two identical exits is assigned");
        check(match.unassigned.size() == 1, "the identical second exit is not reused");
    }

    private static void testNoPreRequestAssignment() {
        List<RunExitMatcher.RunWindow> runs = Arrays.asList(
                new RunExitMatcher.RunWindow("only", 5000L));
        List<RunExitMatcher.ExitRecord> exits = Arrays.asList(
                exit(4999L, 10, 0, "USER_REQUESTED"),
                exit(5000L, 1, 0, "EXIT_SELF"));
        RunExitMatcher.Match match = RunExitMatcher.assign(runs, exits, 6000L);
        check(match.forRun("only").timestampMs == 5000L,
                "exit exactly at request time is accepted");
        check(match.unassigned.contains(exits.get(0)),
                "exit one ms before request is never assigned");
    }

    private static void testBinding() {
        RunBinding.Result current = RunBinding.classify("R008-build", "d" + "0".repeat(63), 5005,
                "R008-build", "d" + "0".repeat(63), 5005);
        check(current.isCurrent(), "matching run is current");
        RunBinding.Result oldBuild = RunBinding.classify("R008-build", "d" + "0".repeat(63), 5005,
                "R007-build", "d" + "0".repeat(63), 5005);
        check(!oldBuild.isCurrent() && oldBuild.reasons.contains("identity_build_mismatch"),
                "old build is excluded");
        RunBinding.Result oldData = RunBinding.classify("R008-build", "d" + "0".repeat(63), 5005,
                "R008-build", "c" + "0".repeat(63), 5005);
        check(!oldData.isCurrent() && oldData.reasons.contains("data_xp3_sha256_mismatch"),
                "old data hash is excluded");
        RunBinding.Result oldVersion = RunBinding.classify("R008-build", "d" + "0".repeat(63), 5005,
                "R008-build", "d" + "0".repeat(63), 5003);
        check(!oldVersion.isCurrent() && oldVersion.reasons.contains("version_code_mismatch"),
                "old version is excluded");
        RunBinding.Result missing = RunBinding.classify("R008-build", "d" + "0".repeat(63), 5005,
                "", "", -1);
        check(!missing.isCurrent(), "missing request identity is never current");
    }

    private static void testLogcatFilter() {
        long start = 1795672657000L;   // 13:57:37
        long now = 1795672832000L;     // 14:00:32
        String dump = String.join("\n",
                "11-26 13:57:30.000  1234  1234 I SDL/APP : before request",
                "11-26 13:57:38.000  1234  1234 I SDL/APP : TVP Log system initialized with level: 2",
                "11-26 13:57:38.100  9999  9999 I SDL/APP : other app",
                "11-26 13:57:40.200  1234  1234 I SDL/APP : SD_CLEAN ok=1 errors=none",
                "11-26 13:57:40.300  1234  1234 I SDL/APP : SD_END ok=1 mode=correctness failed=0 error=none",
                "11-26 13:57:41.000  1234  1234 I ShutterDiag: archive complete");
        String filtered = LogcatFilter.filter(dump, 1234, start, now);
        check(!filtered.contains("before request"), "pre-request logcat line filtered");
        check(!filtered.contains("other app"), "other pid filtered");
        check(filtered.contains("TVP Log system initialized"), "engine line retained");
        check(filtered.contains("SD_END"), "terminal line retained");
        check(filtered.contains("ShutterDiag"), "same-pid launcher line retained for provenance");
        check(LogcatFilter.complete(filtered), "complete logcat accepted");
        String onlySd = String.join("\n",
                "11-26 13:57:40.200  1234  1234 I SDL/APP : SD_CLEAN ok=1 errors=none",
                "11-26 13:57:40.300  1234  1234 I SDL/APP : SD_END ok=1 mode=correctness failed=0 error=none");
        check(!LogcatFilter.complete(onlySd), "SD-only logcat is not a complete engine console");
        check(LogcatFilter.engineMessages(onlySd).size() == 2, "engine tag parsing");
        check(LogcatFilter.engineMessages(dump).size() == 5, "all engine messages parsed");
    }

    public static void main(String[] args) {
        testRealXiaomi14History();
        testDuplicateTimestampSingleUse();
        testNoPreRequestAssignment();
        testBinding();
        testLogcatFilter();
        System.out.println("RunExitMatcherTest PASS checks=" + checks);
    }
}