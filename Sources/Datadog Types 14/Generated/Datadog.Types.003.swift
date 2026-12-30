public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceNowTemplateCreateRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ServiceNowTemplateCreateRequestAttributes
        public let type: Datadog.ServiceNowTemplateCreateRequestData.TypeValue

        public init(attributes: Datadog.ServiceNowTemplateCreateRequestAttributes) {
            self.attributes = attributes
            self.type = .servicenowTemplates
        }

        private init(attributes: Datadog.ServiceNowTemplateCreateRequestAttributes, type: Datadog.ServiceNowTemplateCreateRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.ServiceNowTemplateCreateRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ServiceNowTemplateCreateRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case servicenowTemplates = "servicenow_templates"
    }
}
