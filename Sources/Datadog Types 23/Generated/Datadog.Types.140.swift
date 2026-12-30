public import Datadog_Types_1
public import Datadog_Types_20
public import Datadog_Types_22
public import JSON

extension Datadog {
    public enum SecurityMonitoringRuleValidatePayload: Hashable, Sendable, JSON.Coded {
        indirect case securityMonitoringStandardRulePayload(Datadog.SecurityMonitoringStandardRulePayload)
        indirect case securityMonitoringSignalRulePayload(Datadog.SecurityMonitoringSignalRulePayload)
        indirect case cloudConfigurationRulePayload(Datadog.CloudConfigurationRulePayload)
        case other(JSON)
    }
}

extension Datadog.SecurityMonitoringRuleValidatePayload {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject
                    && (json["type"] == .string("api_security")
                        || json["type"] == .string("application_security")
                        || json["type"] == .string("log_detection")
                        || json["type"] == .string("workload_activity")
                        || json["type"] == .string("workload_security"))
                {
                    return .securityMonitoringStandardRulePayload(try Datadog.SecurityMonitoringStandardRulePayload.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("signal_correlation") {
                    return .securityMonitoringSignalRulePayload(try Datadog.SecurityMonitoringSignalRulePayload.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("cloud_configuration") { return .cloudConfigurationRulePayload(try Datadog.CloudConfigurationRulePayload.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .securityMonitoringStandardRulePayload(let value): try Datadog.SecurityMonitoringStandardRulePayload.coder.json(value)
                case .securityMonitoringSignalRulePayload(let value): try Datadog.SecurityMonitoringSignalRulePayload.coder.json(value)
                case .cloudConfigurationRulePayload(let value): try Datadog.CloudConfigurationRulePayload.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
