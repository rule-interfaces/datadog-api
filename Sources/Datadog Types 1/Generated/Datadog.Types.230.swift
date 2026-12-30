public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSRegionsIncludeAll: Hashable, Sendable, JSON.Coded {
        public var includeAll: Bool

        public init(includeAll: Bool) {
            self.includeAll = includeAll
        }
    }
}
