public interface IQueueDispatcher {
    void dispatch(Queueable job);
}