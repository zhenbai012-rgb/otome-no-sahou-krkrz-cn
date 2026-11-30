package jp.wamsoft.krkrz.shutterdiag;

import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.Date;
import java.util.List;
import java.util.Locale;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * R008: pure parsing/filtering for this diagnostic app's own logcat capture.
 *
 * Engine logs on this Android build go through SDL_Log to logcat; the engine's
 * file logger is a stub. The capture is bounded by pid and request time, and is
 * accepted as an engine console only when it contains a real SDL/APP line that
 * is not one of the fixture's SD_* events.
 *
 * Pure java.util/java.text so it can be unit-tested on a plain JDK.
 */
public final class LogcatFilter {
    private static final Pattern THREADTIME = Pattern.compile(
            "^(\\d{2}-\\d{2}\\s+\\d{2}:\\d{2}:\\d{2}\\.\\d{3})\\s+(\\d+)\\s+(\\d+)\\s+[VDIWEF]\\s+(\\S+)\\s*:?\\s?(.*)$");

    private LogcatFilter() {
    }

    public static final class Line {
        public final boolean parsed;
        public final int pid;
        public final String tag;
        public final String message;
        public final long timestampMs;

        Line(boolean parsed, int pid, String tag, String message, long timestampMs) {
            this.parsed = parsed;
            this.pid = pid;
            this.tag = tag == null ? "" : tag;
            this.message = message == null ? "" : message;
            this.timestampMs = timestampMs;
        }

        public boolean isEngine() {
            return tag.equals("SDL") || tag.startsWith("SDL/");
        }
    }

    public static Line parseLine(String line, long referenceMs) {
        Matcher matcher = THREADTIME.matcher(line == null ? "" : line);
        if (!matcher.matches()) {
            return new Line(false, -1, "", "", -1);
        }
        int pid;
        try {
            pid = Integer.parseInt(matcher.group(2));
        } catch (NumberFormatException e) {
            pid = -1;
        }
        return new Line(true, pid, matcher.group(4), matcher.group(5),
                parseThreadtime(matcher.group(1), referenceMs));
    }

    static long parseThreadtime(String stamp, long referenceMs) {
        try {
            SimpleDateFormat format = new SimpleDateFormat("MM-dd HH:mm:ss.SSS", Locale.US);
            format.setLenient(false);
            Date date = format.parse(stamp);
            Calendar parsed = Calendar.getInstance();
            parsed.setTime(date);
            Calendar reference = Calendar.getInstance();
            reference.setTimeInMillis(referenceMs);
            parsed.set(Calendar.YEAR, reference.get(Calendar.YEAR));
            long value = parsed.getTimeInMillis();
            if (value > referenceMs + 24L * 3600 * 1000) {
                Calendar previousYear = Calendar.getInstance();
                previousYear.setTimeInMillis(value);
                previousYear.add(Calendar.YEAR, -1);
                value = previousYear.getTimeInMillis();
            }
            return value;
        } catch (Exception e) {
            return -1;
        }
    }

    /** Filter a `logcat -d -v threadtime` dump to one pid and one run window. */
    public static String filter(String dump, int pid, long startMs, long nowMs) {
        if (dump == null || dump.isEmpty()) return "";
        StringBuilder out = new StringBuilder();
        long low = startMs > 0 ? startMs - 2000 : Long.MIN_VALUE;
        long high = nowMs + 5000;
        for (String line : dump.split("\\r?\\n")) {
            Line parsed = parseLine(line, nowMs);
            if (!parsed.parsed || parsed.pid != pid) continue;
            if (parsed.timestampMs > 0 && (parsed.timestampMs < low || parsed.timestampMs > high)) {
                continue;
            }
            out.append(line).append('\n');
        }
        return out.toString();
    }

    public static List<String> engineMessages(String text) {
        List<String> out = new ArrayList<>();
        for (String line : text.split("\\r?\\n")) {
            Line parsed = parseLine(line, System.currentTimeMillis());
            if (parsed.parsed && parsed.isEngine()) out.add(parsed.message);
        }
        return out;
    }

    public static boolean complete(String text) {
        if (text == null || text.isEmpty()) return false;
        int ends = 0;
        int cleans = 0;
        int nonSd = 0;
        for (String line : text.split("\\r?\\n")) {
            if (line.contains("SD_END ")) ends++;
            if (line.contains("SD_CLEAN ")) cleans++;
            Line parsed = parseLine(line, System.currentTimeMillis());
            if (parsed.parsed && parsed.isEngine() && !parsed.message.startsWith("SD_")) nonSd++;
        }
        return ends == 1 && cleans <= 1 && nonSd > 0;
    }
}