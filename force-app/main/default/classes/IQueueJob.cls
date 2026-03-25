public interface IQueueJob {
    void execute(Map<String, Object> params);
}