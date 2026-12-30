public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostmortemTemplateDataRequest: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.PostmortemTemplateAttributesRequest
        public var type: Datadog.PostmortemTemplateDataRequest.TypeValue
        public var id: String?
        public var relationships: Datadog.PostmortemTemplateCreateRelationships?

        public init(
            attributes: Datadog.PostmortemTemplateAttributesRequest,
            type: Datadog.PostmortemTemplateDataRequest.TypeValue,
            id: String? = nil,
            relationships: Datadog.PostmortemTemplateCreateRelationships? = nil
        ) {
            self.attributes = attributes
            self.type = type
            self.id = id
            self.relationships = relationships
        }
    }
}

extension Datadog.PostmortemTemplateDataRequest.TypeValue {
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

extension Datadog.PostmortemTemplateDataRequest {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case postmortemTemplates
        case postmortemTemplate
        case other(String)
    }
}
