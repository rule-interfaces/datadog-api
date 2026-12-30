public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSMetricNameFiltersIncludeOnly: Hashable, Sendable, JSON.Coded {
        public var includeOnly: [String]
        public var namespace: String

        public init(includeOnly: [String], namespace: String) {
            self.includeOnly = includeOnly
            self.namespace = namespace
        }
    }
}
