package jp.wamsoft.krkrz;

import java.io.File;
import java.io.IOException;
import java.io.RandomAccessFile;
import java.nio.charset.Charset;
import java.nio.charset.StandardCharsets;

/** Bounded result read which keeps the file's encoding when seeking past its BOM. */
final class AcceptanceResultTail {
    static String read(File file) throws IOException {
        try (RandomAccessFile input = new RandomAccessFile(file, "r")) {
            long size = input.length();
            int first = size > 0 ? input.read() : -1;
            int second = size > 1 ? input.read() : -1;
            boolean le = first == 0xff && second == 0xfe;
            boolean be = first == 0xfe && second == 0xff;
            boolean wide = le || be;
            long start = Math.max(wide ? 2 : 0, size - 256 * 1024);
            if (wide && (start & 1) != 0) start++;
            int count = (int) Math.max(0, size - start);
            if (wide) count &= ~1;
            byte[] raw = new byte[count];
            input.seek(start);
            input.readFully(raw);
            Charset charset = le ? StandardCharsets.UTF_16LE
                    : be ? StandardCharsets.UTF_16BE : StandardCharsets.UTF_8;
            return new String(raw, charset);
        }
    }
}
