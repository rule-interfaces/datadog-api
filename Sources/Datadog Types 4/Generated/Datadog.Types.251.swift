public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListConnectionsResponseDataAttributesConnectionsItemsDetailsRefTable: Hashable, Sendable, JSON.Coded {
        public var tableId: String?
        public var tableName: String?

        public init(tableId: String? = nil, tableName: String? = nil) {
            self.tableId = tableId
            self.tableName = tableName
        }
    }
}
