public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMTimeseriesAggregateAttributes: Hashable, Sendable, JSON.Coded {
        public var aggregations: [String: [String: Double?]]
        public var count: Int64
        public var name: String
        public var schema: String

        public init(aggregations: [String: [String: Double?]], count: Int64, name: String, schema: String) {
            self.aggregations = aggregations
            self.count = count
            self.name = name
            self.schema = schema
        }
    }
}
