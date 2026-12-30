public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSNamespaceFiltersExcludeOnly: Hashable, Sendable, JSON.Coded {
        public var excludeOnly: [String]

        public init(excludeOnly: [String]) {
            self.excludeOnly = excludeOnly
        }
    }
}
