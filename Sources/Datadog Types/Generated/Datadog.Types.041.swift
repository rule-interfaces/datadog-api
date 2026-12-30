public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_20
public import Datadog_Types_24
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EscalationPolicies: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.EscalationPolicyListItem]
        public var included: [Datadog.EscalationPolicyIncluded]?
        public var meta: Datadog.EscalationPoliciesResponseMeta?

        public init(data: [Datadog.EscalationPolicyListItem], included: [Datadog.EscalationPolicyIncluded]? = nil, meta: Datadog.EscalationPoliciesResponseMeta? = nil) {
            self.data = data
            self.included = included
            self.meta = meta
        }
    }
}
