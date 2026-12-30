public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatasetListQuerySort: Hashable, Sendable, JSON.Coded {
        public var fields: [Datadog.DatasetListQuerySortField]

        public init(fields: [Datadog.DatasetListQuerySortField]) {
            self.fields = fields
        }
    }
}
