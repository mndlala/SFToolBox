public class GenericQueueable implements Queueable {

    private Type jobType;
    private Map<String, Object> params;

    public GenericQueueable(Type jobType, Map<String, Object> params) {
        this.jobType = jobType;
        this.params = params;
    }

    public void execute(QueueableContext context) {
        IQueueJob job = (IQueueJob) jobType.newInstance();
        job.execute(params);
    }
}