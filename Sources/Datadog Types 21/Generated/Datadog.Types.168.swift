import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorUserTemplateResponseDataWithVersions: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.MonitorUserTemplateResponseDataWithVersions.TypeValue.monitorUserTemplate)
        public let type: Datadog.MonitorUserTemplateResponseDataWithVersions.TypeValue
        public var attributes: Datadog.MonitorUserTemplate?
        public var id: String?

        public init(attributes: Datadog.MonitorUserTemplate? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .monitorUserTemplate
        }

        private init(type: Datadog.MonitorUserTemplateResponseDataWithVersions.TypeValue, attributes: Datadog.MonitorUserTemplate?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.MonitorUserTemplateResponseDataWithVersions.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MonitorUserTemplateResponseDataWithVersions {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case monitorUserTemplate = "monitor-user-template"
    }
}
