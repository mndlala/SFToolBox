public interface IQueryExecutor {
    List<SObject> execute(String soql);
}