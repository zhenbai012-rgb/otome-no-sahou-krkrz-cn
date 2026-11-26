package jp.wamsoft.krkrz;

import java.io.File;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;

public final class AcceptanceResultTailTest {
    public static void main(String[] args) throws Exception {
        int checks = 0;
        // Real R013 results include the 272784-byte UTF-16LE fixedab trace.
        for (int i = 0; i < 2; i++) {
            String text = AcceptanceResultTail.read(new File(args[i]));
            if (!text.contains("SD_EOF") || !text.contains("SD_END ok=1"))
                throw new AssertionError("actual result not detected: " + args[i]);
            checks++;
        }
        File temporary = new File(args[2]);
        String text = "x".repeat(300001) + "\nSD_END ok=1\nSD_EOF\n";
        for (boolean bigEndian : new boolean[] {false, true}) {
            byte[] payload = text.getBytes(bigEndian ? StandardCharsets.UTF_16BE : StandardCharsets.UTF_16LE);
            byte[] data = new byte[payload.length + 2];
            data[0] = (byte) (bigEndian ? 0xfe : 0xff);
            data[1] = (byte) (bigEndian ? 0xff : 0xfe);
            System.arraycopy(payload, 0, data, 2, payload.length);
            Files.write(temporary.toPath(), data);
            if (!AcceptanceResultTail.read(temporary).endsWith("SD_EOF\n"))
                throw new AssertionError("wide tail decoding");
            checks++;
        }
        Files.write(temporary.toPath(), text.getBytes(StandardCharsets.UTF_8));
        if (!AcceptanceResultTail.read(temporary).endsWith("SD_EOF\n"))
            throw new AssertionError("UTF8 tail decoding");
        checks++;
        Files.write(temporary.toPath(), "SD_END ok=0\nSD_PARTIAL\n".getBytes(StandardCharsets.UTF_8));
        if (AcceptanceResultTail.read(temporary).contains("SD_EOF"))
            throw new AssertionError("partial result");
        checks++;
        Files.delete(temporary.toPath());
        System.out.println("R013_RESULT_TAIL PASS checks=" + checks);
    }
}
