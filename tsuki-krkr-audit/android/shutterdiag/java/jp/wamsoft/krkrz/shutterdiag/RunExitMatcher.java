package jp.wamsoft.krkrz.shutterdiag;

import java.util.ArrayList;
import java.util.Comparator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/**
 * R008: bind ApplicationExitInfo records to diagnostic runs without the old
 * ambiguity.
 *
 * Rules (deliberately simple and testable):
 *   * a run window starts at its own run-request time; an exit recorded before
 *     that request is never assigned to the run;
 *   * the window ends at the next run-request time (exclusive) or at the
 *     observation time for the newest run, whichever is earlier;
 *   * exactly one exit is assigned per run, the earliest unused exit inside the
 *     window; every exit is used at most once.
 *
 * This class intentionally uses only java.util so it can be compiled and run on
 * a plain JDK (see android/shutterdiag/test).
 */
public final class RunExitMatcher {
    private RunExitMatcher() {
    }

    public static final class RunWindow {
        public final String run;
        public final long startMs;

        public RunWindow(String run, long startMs) {
            this.run = run;
            this.startMs = startMs;
        }
    }

    public static final class ExitRecord {
        public final long timestampMs;
        public final int reasonCode;
        public final int status;
        public final String reason;
        public final String processName;

        public ExitRecord(long timestampMs, int reasonCode, int status,
                          String reason, String processName) {
            this.timestampMs = timestampMs;
            this.reasonCode = reasonCode;
            this.status = status;
            this.reason = reason == null ? "" : reason;
            this.processName = processName == null ? "" : processName;
        }
    }

    public static final class Match {
        public final Map<String, ExitRecord> assigned = new LinkedHashMap<>();
        public final Map<String, Long> windowStartMs = new LinkedHashMap<>();
        public final Map<String, Long> windowEndMs = new LinkedHashMap<>();
        public final Map<String, Integer> candidateCounts = new LinkedHashMap<>();
        public final Map<String, List<ExitRecord>> alternates = new LinkedHashMap<>();
        public final List<ExitRecord> unassigned = new ArrayList<>();
        public final Map<ExitRecord, String> unassignedReasons = new LinkedHashMap<>();

        public ExitRecord forRun(String run) {
            return assigned.get(run);
        }
    }

    public static Match assign(List<RunWindow> runs, List<ExitRecord> exits, long observationMs) {
        Match match = new Match();
        List<RunWindow> sorted = new ArrayList<>(runs);
        sorted.sort(Comparator.comparingLong((RunWindow w) -> w.startMs)
                .thenComparing(w -> w.run));
        boolean[] used = new boolean[exits.size()];

        for (int i = 0; i < sorted.size(); i++) {
            RunWindow window = sorted.get(i);
            long end = i + 1 < sorted.size() ? sorted.get(i + 1).startMs : observationMs;
            // Never look at an exit from before this request, and keep the
            // newest window bounded by the observation time.
            if (end < window.startMs) end = window.startMs;
            match.windowStartMs.put(window.run, window.startMs);
            match.windowEndMs.put(window.run, end);

            List<Integer> candidates = new ArrayList<>();
            for (int j = 0; j < exits.size(); j++) {
                if (used[j]) continue;
                long ts = exits.get(j).timestampMs;
                if (ts >= window.startMs && ts < end) candidates.add(j);
            }
            match.candidateCounts.put(window.run, candidates.size());
            if (candidates.isEmpty()) continue;
            candidates.sort(Comparator.comparingLong(j -> exits.get(j).timestampMs));
            int chosen = candidates.get(0);
            used[chosen] = true;
            match.assigned.put(window.run, exits.get(chosen));
            if (candidates.size() > 1) {
                List<ExitRecord> alternates = new ArrayList<>();
                for (int k = 1; k < candidates.size(); k++) {
                    alternates.add(exits.get(candidates.get(k)));
                }
                match.alternates.put(window.run, alternates);
            }
        }

        long firstStart = sorted.isEmpty() ? Long.MAX_VALUE : sorted.get(0).startMs;
        for (int j = 0; j < exits.size(); j++) {
            if (used[j]) continue;
            ExitRecord exit = exits.get(j);
            match.unassigned.add(exit);
            if (exit.timestampMs < firstStart) {
                match.unassignedReasons.put(exit, "before_first_request");
            } else if (exit.timestampMs >= observationMs) {
                match.unassignedReasons.put(exit, "at_or_after_observation");
            } else {
                match.unassignedReasons.put(exit, "outside_run_window_or_extra_candidate");
            }
        }
        return match;
    }
}