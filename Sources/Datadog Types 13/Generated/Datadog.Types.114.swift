public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatchDegradationTemplateRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var componentsAffected: [Datadog.PatchDegradationTemplateRequestDataAttributesComponentsAffectedItems]?
        public var degradationTitle: String?
        public var name: String?
        public var updates: [Datadog.PatchDegradationTemplateRequestDataAttributesUpdatesItems]?

        public init(
            componentsAffected: [Datadog.PatchDegradationTemplateRequestDataAttributesComponentsAffectedItems]? = nil,
            degradationTitle: String? = nil,
            name: String? = nil,
            updates: [Datadog.PatchDegradationTemplateRequestDataAttributesUpdatesItems]? = nil
        ) {
            self.componentsAffected = componentsAffected
            self.degradationTitle = degradationTitle
            self.name = name
            self.updates = updates
        }
    }
}
