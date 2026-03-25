public class MockQueryExecutor implements IQueryExecutor {
    public List<SObject> execute(String soql) {
        return new List<SObject>{
            new Account(Name = 'Mock Account')
        };
    }
}