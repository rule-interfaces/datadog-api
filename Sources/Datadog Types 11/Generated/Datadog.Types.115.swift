public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EscalationPoliciesResponseMeta: Hashable, Sendable, JSON.Coded {
        public var page: Datadog.EscalationPoliciesResponseMetaPage?

        public init(page: Datadog.EscalationPoliciesResponseMetaPage? = nil) {
            self.page = page
        }
    }
}
