public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EscalationPolicyCreateRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var steps: [Datadog.EscalationPolicyCreateRequestDataAttributesStepsItems]
        public var resolvePageOnPolicyEnd: Bool?
        public var retries: Int64?

        public init(name: String, steps: [Datadog.EscalationPolicyCreateRequestDataAttributesStepsItems], resolvePageOnPolicyEnd: Bool? = nil, retries: Int64? = nil) {
            self.name = name
            self.steps = steps
            self.resolvePageOnPolicyEnd = resolvePageOnPolicyEnd
            self.retries = retries
        }
    }
}
