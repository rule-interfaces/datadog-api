public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsPublicProtocolResponseDataAttributesTargetingRulesItems: Hashable, Sendable, JSON.Coded {
        public var conditions: [Datadog.ExperimentsPublicProtocolResponseDataAttributesTargetingRulesItemsConditionsItems]?

        public init(conditions: [Datadog.ExperimentsPublicProtocolResponseDataAttributesTargetingRulesItemsConditionsItems]? = nil) {
            self.conditions = conditions
        }
    }
}
