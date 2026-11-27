package main;

import java.net.http.HttpResponse;
import java.util.List;

import mapping.Patient;
import properties.AppProperties;
import qr.Encoder;
import webclient.WebClient;

public class Main {
    public static void main(String[] args) throws Exception {
        Encoder encoder = Encoder.getInstance();
        // encoder.encode("https://github.com", "qr_code.jpg");
        // System.out.println(AppProperties.get("qr.baseUrl"));
        WebClient<Patient> client = new WebClient<>(Patient.class);
        List<Patient> res = client.send();
        // System.out.println(res);
        encoder.encodePatients(res);
        // System.out.println(res.get(0).getId());
    }
}
