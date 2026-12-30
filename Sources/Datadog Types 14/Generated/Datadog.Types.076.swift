public import Coder
public import Datadog_Types_1
public import Datadog_Types_7
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceNowTemplateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ServiceNowTemplateAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.ServiceNowTemplateData.TypeValue

        public init(attributes: Datadog.ServiceNowTemplateAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .servicenowTemplates
        }

        private init(attributes: Datadog.ServiceNowTemplateAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.ServiceNowTemplateData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.ServiceNowTemplateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ServiceNowTemplateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case servicenowTemplates = "servicenow_templates"
    }
}
