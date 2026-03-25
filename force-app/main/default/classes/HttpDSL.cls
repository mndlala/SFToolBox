public class HttpDSL {

    private HttpRequest req = new HttpRequest();
    private IHttpClient client = new DefaultHttpClient();

    public static HttpDSL request() {
        return new HttpDSL();
    }

    public HttpDSL method(String method) {
        req.setMethod(method);
        return this;
    }

    public HttpDSL endpoint(String url) {
        req.setEndpoint(url);
        return this;
    }

    public HttpDSL headers(Map<String, String> headers) {
        for (String key : headers.keySet()) {
            req.setHeader(key, headers.get(key));
        }
        return this;
    }

    public HttpDSL body(String body) {
        req.setBody(body);
        return this;
    }

    public HttpDSL withClient(IHttpClient client) {
        this.client = client;
        return this;
    }

    public HttpResponse send() {
        return client.send(req);
    }
}