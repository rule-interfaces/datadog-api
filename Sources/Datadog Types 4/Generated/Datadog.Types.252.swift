public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListConnectionsResponseDataAttributesConnectionsItemsDetailsSnowflake: Hashable, Sendable, JSON.Coded {
        public var accountId: String?
        public var databaseName: String?
        public var schema: String?
        public var tableName: String?

        public init(accountId: String? = nil, databaseName: String? = nil, schema: String? = nil, tableName: String? = nil) {
            self.accountId = accountId
            self.databaseName = databaseName
            self.schema = schema
            self.tableName = tableName
        }
    }
}
