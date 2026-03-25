public with sharing class Query {

    private String objectName;
    private List<String> fields = new List<String>();
    private String whereClause;
    private Integer limitSize;

    private IQueryExecutor executor;

    private Query() {
        this.executor = new QueryExecutor();
    }

    public static Query FromKeyWord(String objectName) {
        Query q = new Query();
        q.objectName = objectName;
        return q;
    }

    public Query selectFields(List<String> fields) {
        this.fields = fields;
        return this;
    }

    public Query whereClause(String whereClause) {
        this.whereClause = whereClause;
        return this;
    }

    public Query limitKeyword(Integer limitSize) {
        this.limitSize = limitSize;
        return this;
    }

    public Query withExecutor(IQueryExecutor executor) {
        this.executor = executor;
        return this;
    }

    public List<SObject> execute() {
        String soql = 'SELECT ' + String.join(fields, ',') +
                      ' FROM ' + objectName;

        if (whereClause != null) {
            soql += ' WHERE ' + whereClause;
        }

        if (limitSize != null) {
            soql += ' LIMIT ' + limitSize;
        }

        return executor.execute(soql);
    }
}