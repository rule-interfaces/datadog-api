public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorUserTemplateCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.MonitorUserTemplateRequestAttributes
        public let type: Datadog.MonitorUserTemplateCreateData.TypeValue

        public init(attributes: Datadog.MonitorUserTemplateRequestAttributes) {
            self.attributes = attributes
            self.type = .monitorUserTemplate
        }

        private init(attributes: Datadog.MonitorUserTemplateRequestAttributes, type: Datadog.MonitorUserTemplateCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.MonitorUserTemplateCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MonitorUserTemplateCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case monitorUserTemplate = "monitor-user-template"
    }
}
