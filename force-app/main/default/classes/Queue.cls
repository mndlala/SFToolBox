public class Queue {

    private Type jobType;
    private Map<String, Object> params;

    public static Queue job(Type jobType) {
        Queue q = new Queue();
        q.jobType = jobType;
        return q;
    }

    public Queue withParams(Map<String, Object> params) {
        this.params = params;
        return this;
    }

    public void dispatch() {
        System.enqueueJob(new GenericQueueable(jobType, params));
    }
}