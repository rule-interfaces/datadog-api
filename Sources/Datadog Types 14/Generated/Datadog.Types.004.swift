public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceNowTemplateUpdateRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ServiceNowTemplateUpdateRequestAttributes
        public let type: Datadog.ServiceNowTemplateUpdateRequestData.TypeValue

        public init(attributes: Datadog.ServiceNowTemplateUpdateRequestAttributes) {
            self.attributes = attributes
            self.type = .servicenowTemplates
        }

        private init(attributes: Datadog.ServiceNowTemplateUpdateRequestAttributes, type: Datadog.ServiceNowTemplateUpdateRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.ServiceNowTemplateUpdateRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ServiceNowTemplateUpdateRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case servicenowTemplates = "servicenow_templates"
    }
}
