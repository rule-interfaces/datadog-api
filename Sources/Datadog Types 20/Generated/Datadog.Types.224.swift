public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DegradationTemplateData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.DegradationTemplateData.TypeValue
        public var attributes: Datadog.DegradationTemplateDataAttributes?
        public var id: String?
        public var relationships: Datadog.DegradationTemplateDataRelationships?

        public init(attributes: Datadog.DegradationTemplateDataAttributes? = nil, id: String? = nil, relationships: Datadog.DegradationTemplateDataRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .degradationTemplates
        }

        private init(
            type: Datadog.DegradationTemplateData.TypeValue,
            attributes: Datadog.DegradationTemplateDataAttributes?,
            id: String?,
            relationships: Datadog.DegradationTemplateDataRelationships?
        ) {
            self.type = type
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
        }
    }
}

extension Datadog.DegradationTemplateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DegradationTemplateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case degradationTemplates = "degradation_templates"
    }
}
