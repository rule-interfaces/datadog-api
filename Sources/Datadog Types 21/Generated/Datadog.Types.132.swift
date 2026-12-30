public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostmortemTemplateDataResponse: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.PostmortemTemplateAttributesResponse
        public var id: String
        public var type: Datadog.PostmortemTemplateDataResponse.TypeValue
        public var relationships: Datadog.PostmortemTemplateResponseRelationships?

        public init(
            attributes: Datadog.PostmortemTemplateAttributesResponse,
            id: String,
            type: Datadog.PostmortemTemplateDataResponse.TypeValue,
            relationships: Datadog.PostmortemTemplateResponseRelationships? = nil
        ) {
            self.attributes = attributes
            self.id = id
            self.type = type
            self.relationships = relationships
        }
    }
}

extension Datadog.PostmortemTemplateDataResponse.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "postmortem_templates": .postmortemTemplates
            case "postmortem_template": .postmortemTemplate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .postmortemTemplates: "postmortem_templates"
        case .postmortemTemplate: "postmortem_template"
        case .other(let value): value
        }
    }
}

extension Datadog.PostmortemTemplateDataResponse {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case postmortemTemplates
        case postmortemTemplate
        case other(String)
    }
}
