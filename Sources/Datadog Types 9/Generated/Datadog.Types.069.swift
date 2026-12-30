import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuditLogsEvent: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.AuditLogsEvent.TypeValue.audit)
        public let type: Datadog.AuditLogsEvent.TypeValue
        public var attributes: Datadog.AuditLogsEventAttributes?
        public var id: String?

        public init(attributes: Datadog.AuditLogsEventAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .audit
        }

        private init(type: Datadog.AuditLogsEvent.TypeValue, attributes: Datadog.AuditLogsEventAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.AuditLogsEvent.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AuditLogsEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case audit
    }
}
