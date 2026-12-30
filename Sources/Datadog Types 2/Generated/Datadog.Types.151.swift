public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EscalationPolicyDataAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var resolvePageOnPolicyEnd: Bool?
        public var retries: Int64?
        public var tags: [String]?

        public init(name: String, resolvePageOnPolicyEnd: Bool? = nil, retries: Int64? = nil, tags: [String]? = nil) {
            self.name = name
            self.resolvePageOnPolicyEnd = resolvePageOnPolicyEnd
            self.retries = retries
            self.tags = tags
        }
    }
}
