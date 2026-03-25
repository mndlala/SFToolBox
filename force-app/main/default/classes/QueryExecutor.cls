public class QueryExecutor implements IQueryExecutor {
    public List<SObject> execute(String soql) {
        return Database.query(soql);
    }
}