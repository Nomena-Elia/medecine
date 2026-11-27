package qr;

import java.io.IOException;
import java.nio.file.FileSystem;
import java.nio.file.FileSystems;
import java.nio.file.Path;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import com.google.zxing.BarcodeFormat;
import com.google.zxing.EncodeHintType;
import com.google.zxing.MultiFormatWriter;
import com.google.zxing.WriterException;
import com.google.zxing.client.j2se.MatrixToImageWriter;
import com.google.zxing.common.BitMatrix;
import com.google.zxing.qrcode.decoder.ErrorCorrectionLevel;

import mapping.Patient;
import properties.AppProperties;

public class Encoder {
    private Map<EncodeHintType, Object> hints;
    private MultiFormatWriter multiWriter;
    private static Encoder instance;
    private int height;
    private int width;
    private FileSystem fs;
    private Saver saver;

    public int getHeight() {
        return height;
    }

    public void setHeight(int height) {
        this.height = height;
    }

    public int getWidth() {
        return width;
    }

    public void setWidth(int width) {
        this.width = width;
    }

    private Encoder() {
        setHeight(300);
        setWidth(300);
        hints = new HashMap<>();
        hints.put(EncodeHintType.CHARACTER_SET, "UTF-8");
        hints.put(EncodeHintType.ERROR_CORRECTION, ErrorCorrectionLevel.H);
        multiWriter = new MultiFormatWriter();
        fs = FileSystems.getDefault();
        saver = new Saver();
    }

    public static Encoder getInstance() {
        if(instance == null) {
            instance = new Encoder();
        }
        return instance;
    }

    public void encode(String data, String fileName) throws WriterException, IOException {
        BitMatrix bitMatrix = multiWriter.encode(
            AppProperties.get("qr.baseUrl") + data, 
            BarcodeFormat.QR_CODE, 
            getWidth(), 
            getHeight(),
            hints
        );
        Path path = fs.getPath(saver.prepareDir(data) + fileName);
        MatrixToImageWriter.writeToPath(bitMatrix, "JPEG", path);
    }

    public void encodePatients(List<Patient> patients) throws Exception {
        for(Patient p : patients) {
            encode(String.valueOf(p.getId()), p.getId() + "-" + "qr_code.jpg");
        }
    }
}
