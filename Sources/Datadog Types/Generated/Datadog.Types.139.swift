public import Datadog_Types_1
public import Datadog_Types_24
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RuleVersionHistory: Hashable, Sendable, JSON.Coded {
        public var count: Int32?
        public var data: [String: Datadog.RuleVersions]?

        public init(count: Int32? = nil, data: [String: Datadog.RuleVersions]? = nil) {
            self.count = count
            self.data = data
        }
    }
}
