package qr;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;

import mapping.Patient;
import properties.AppProperties;

public class Saver {

    private String saveDirGlobal;
    private String qrCodeSub = "qrcode";

    public String getSaveDirGlobal() {
        return saveDirGlobal;
    }

    public void setSaveDirGlobal(String saveDirGlobal) {
        this.saveDirGlobal = saveDirGlobal;
    }

    public Saver() {
        setSaveDirGlobal(AppProperties.get("qr.saveDir"));
    }

    public String prepareDir(String p) throws IOException {
        String idStr = p;
        Path path = Paths.get(saveDirGlobal, idStr, qrCodeSub);
        Files.createDirectories(path);
        return path.toAbsolutePath().toString() + "/";
    }
}
