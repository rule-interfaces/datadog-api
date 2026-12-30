public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSRegionsIncludeOnly: Hashable, Sendable, JSON.Coded {
        public var includeOnly: [String]

        public init(includeOnly: [String]) {
            self.includeOnly = includeOnly
        }
    }
}
