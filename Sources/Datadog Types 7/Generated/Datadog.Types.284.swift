public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringContentPackAuditDetails: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.SecurityMonitoringContentPackAuditDetails.TypeValue

        public init() {
            self.type = .audit
        }

        private init(type: Datadog.SecurityMonitoringContentPackAuditDetails.TypeValue) {
            self.type = type
        }
    }
}

extension Datadog.SecurityMonitoringContentPackAuditDetails.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityMonitoringContentPackAuditDetails {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case audit
    }
}
