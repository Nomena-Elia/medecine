package properties;

import java.io.FileInputStream;
import java.io.InputStream;
import java.util.Properties;

public class AppProperties {
    private static Properties properties;

    static {
        properties = new Properties();
        try(InputStream input = new FileInputStream("qr.properties")) {
            properties.load(input);
        } catch(Exception e) {
            e.printStackTrace();
            System.exit(1);
        }
    }

    public static String get(String key) {
        return properties.getProperty(key);
    }

}
