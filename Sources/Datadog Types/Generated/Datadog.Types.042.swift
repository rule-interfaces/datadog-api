public import Datadog_Types_1
public import Datadog_Types_20
public import Datadog_Types_24
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EscalationPolicy: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.EscalationPolicyData?
        public var included: [Datadog.EscalationPolicyIncluded]?

        public init(data: Datadog.EscalationPolicyData? = nil, included: [Datadog.EscalationPolicyIncluded]? = nil) {
            self.data = data
            self.included = included
        }
    }
}
