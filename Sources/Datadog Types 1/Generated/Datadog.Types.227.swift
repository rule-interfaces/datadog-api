public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSMetricNameFiltersExcludeOnly: Hashable, Sendable, JSON.Coded {
        public var excludeOnly: [String]
        public var namespace: String

        public init(excludeOnly: [String], namespace: String) {
            self.excludeOnly = excludeOnly
            self.namespace = namespace
        }
    }
}
