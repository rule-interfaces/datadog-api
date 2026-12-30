public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorUserTemplateUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.MonitorUserTemplateRequestAttributes
        public var id: String
        public let type: Datadog.MonitorUserTemplateUpdateData.TypeValue

        public init(attributes: Datadog.MonitorUserTemplateRequestAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .monitorUserTemplate
        }

        private init(attributes: Datadog.MonitorUserTemplateRequestAttributes, id: String, type: Datadog.MonitorUserTemplateUpdateData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.MonitorUserTemplateUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MonitorUserTemplateUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case monitorUserTemplate = "monitor-user-template"
    }
}
