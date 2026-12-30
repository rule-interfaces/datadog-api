public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntityResponseIncludedRelatedOncallAttributes: Hashable, Sendable, JSON.Coded {
        public var escalations: [Datadog.EntityResponseIncludedRelatedOncallEscalationItem]?
        public var provider: String?

        public init(escalations: [Datadog.EntityResponseIncludedRelatedOncallEscalationItem]? = nil, provider: String? = nil) {
            self.escalations = escalations
            self.provider = provider
        }
    }
}
