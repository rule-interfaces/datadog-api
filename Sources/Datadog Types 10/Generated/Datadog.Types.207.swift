public import Coder
public import Datadog_Types_1
public import Datadog_Types_2
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DegradationTemplateDataAttributes: Hashable, Sendable, JSON.Coded {
        public var componentsAffected: [Datadog.DegradationTemplateDataAttributesComponentsAffectedItems]?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var degradationTitle: String?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var updates: [Datadog.DegradationTemplateDataAttributesUpdatesItems]?

        public init(
            componentsAffected: [Datadog.DegradationTemplateDataAttributesComponentsAffectedItems]? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            degradationTitle: String? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            updates: [Datadog.DegradationTemplateDataAttributesUpdatesItems]? = nil
        ) {
            self.componentsAffected = componentsAffected
            self.createdAt = createdAt
            self.degradationTitle = degradationTitle
            self.modifiedAt = modifiedAt
            self.name = name
            self.updates = updates
        }
    }
}
