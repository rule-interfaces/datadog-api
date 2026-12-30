public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchRowsQueryResponseDataRelationships: Hashable, Sendable, JSON.Coded {
        public var rows: Datadog.BatchRowsQueryResponseDataRelationshipsRows?

        public init(rows: Datadog.BatchRowsQueryResponseDataRelationshipsRows? = nil) {
            self.rows = rows
        }
    }
}
