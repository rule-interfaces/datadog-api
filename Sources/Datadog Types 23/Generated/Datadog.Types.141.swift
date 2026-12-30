public import Datadog_Types_1
public import Datadog_Types_22
public import JSON

extension Datadog {
    public enum SecurityMonitoringRuleResponse: Hashable, Sendable, JSON.Coded {
        indirect case securityMonitoringStandardRuleResponse(Datadog.SecurityMonitoringStandardRuleResponse)
        indirect case securityMonitoringSignalRuleResponse(Datadog.SecurityMonitoringSignalRuleResponse)
        case other(JSON)
    }
}

extension Datadog.SecurityMonitoringRuleResponse {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject
                    && (json["type"] == .string("log_detection")
                        || json["type"] == .string("infrastructure_configuration")
                        || json["type"] == .string("workload_security")
                        || json["type"] == .string("cloud_configuration")
                        || json["type"] == .string("application_security")
                        || json["type"] == .string("api_security")
                        || json["type"] == .string("workload_activity")
                        || json["type"] == .string("workload_hardening"))
                {
                    return .securityMonitoringStandardRuleResponse(try Datadog.SecurityMonitoringStandardRuleResponse.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("signal_correlation") {
                    return .securityMonitoringSignalRuleResponse(try Datadog.SecurityMonitoringSignalRuleResponse.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .securityMonitoringStandardRuleResponse(let value): try Datadog.SecurityMonitoringStandardRuleResponse.coder.json(value)
                case .securityMonitoringSignalRuleResponse(let value): try Datadog.SecurityMonitoringSignalRuleResponse.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
