public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsOccurrenceFilter: Hashable, Sendable, JSON.Coded {
        public var `operator`: String
        public var value: String
        public var meta: [String: String]?

        public init(operator: String, value: String, meta: [String: String]? = nil) {
            self.`operator` = `operator`
            self.value = value
            self.meta = meta
        }
    }
}
