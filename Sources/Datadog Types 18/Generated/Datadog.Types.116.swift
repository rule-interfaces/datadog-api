import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorUserTemplateResponseData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.MonitorUserTemplateResponseData.TypeValue.monitorUserTemplate)
        public let type: Datadog.MonitorUserTemplateResponseData.TypeValue
        public var attributes: Datadog.MonitorUserTemplateResponseAttributes?
        public var id: String?

        public init(attributes: Datadog.MonitorUserTemplateResponseAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .monitorUserTemplate
        }

        private init(type: Datadog.MonitorUserTemplateResponseData.TypeValue, attributes: Datadog.MonitorUserTemplateResponseAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.MonitorUserTemplateResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MonitorUserTemplateResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case monitorUserTemplate = "monitor-user-template"
    }
}
