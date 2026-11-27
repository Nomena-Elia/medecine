package webclient;

import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.time.Duration;
import java.util.List;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.databind.type.CollectionType;

import properties.AppProperties;

public class WebClient<T> {
    private HttpClient client;
    private Class<T> elementType;

    public WebClient(Class<T> elementType) {
        client = HttpClient.newBuilder()
        .version(HttpClient.Version.HTTP_2)
        .connectTimeout(Duration.ofSeconds(10))
        .build();
        this.elementType = elementType;
    }

    public List<T> send() throws Exception {
        HttpRequest request = HttpRequest.newBuilder()
        .uri(URI.create(AppProperties.get("api.source")))
        .header("Accept", "application/json")
        .GET()
        .build();
        ObjectMapper mapper = JsonResources.getMapper();
        HttpResponse<String> res = client.send(request, HttpResponse.BodyHandlers.ofString());
        CollectionType listType = mapper.getTypeFactory()
                .constructCollectionType(List.class, elementType);
        return mapper.readValue(res.body(), listType);
    }

}
