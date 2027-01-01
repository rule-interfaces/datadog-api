public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateDegradationTemplateRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var componentsAffected: [Datadog.CreateDegradationTemplateRequestDataAttributesComponentsAffectedItems]?
        public var degradationTitle: String?
        public var updates: [Datadog.CreateDegradationTemplateRequestDataAttributesUpdatesItems]?

        public init(
            name: String,
            componentsAffected: [Datadog.CreateDegradationTemplateRequestDataAttributesComponentsAffectedItems]? = nil,
            degradationTitle: String? = nil,
            updates: [Datadog.CreateDegradationTemplateRequestDataAttributesUpdatesItems]? = nil
        ) {
            self.name = name
            self.componentsAffected = componentsAffected
            self.degradationTitle = degradationTitle
            self.updates = updates
        }
    }
}
