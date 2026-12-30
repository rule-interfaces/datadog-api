public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchRowsQueryRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var rowIds: [String]
        public var tableId: String

        public init(rowIds: [String], tableId: String) {
            self.rowIds = rowIds
            self.tableId = tableId
        }
    }
}
