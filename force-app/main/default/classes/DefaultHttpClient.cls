public class DefaultHttpClient implements IHttpClient {
    public HttpResponse send(HttpRequest req) {
        return new Http().send(req);
    }
}