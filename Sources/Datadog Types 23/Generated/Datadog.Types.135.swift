public import Datadog_Types_1
public import Datadog_Types_20
public import Datadog_Types_22
public import JSON

extension Datadog {
    public enum SecurityMonitoringRuleCreatePayload: Hashable, Sendable, JSON.Coded {
        indirect case securityMonitoringStandardRuleCreatePayload(Datadog.SecurityMonitoringStandardRuleCreatePayload)
        indirect case securityMonitoringSignalRuleCreatePayload(Datadog.SecurityMonitoringSignalRuleCreatePayload)
        indirect case cloudConfigurationRuleCreatePayload(Datadog.CloudConfigurationRuleCreatePayload)
        case other(JSON)
    }
}

extension Datadog.SecurityMonitoringRuleCreatePayload {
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
                    return .securityMonitoringStandardRuleCreatePayload(try Datadog.SecurityMonitoringStandardRuleCreatePayload.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("signal_correlation") {
                    return .securityMonitoringSignalRuleCreatePayload(try Datadog.SecurityMonitoringSignalRuleCreatePayload.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("cloud_configuration") {
                    return .cloudConfigurationRuleCreatePayload(try Datadog.CloudConfigurationRuleCreatePayload.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .securityMonitoringStandardRuleCreatePayload(let value): try Datadog.SecurityMonitoringStandardRuleCreatePayload.coder.json(value)
                case .securityMonitoringSignalRuleCreatePayload(let value): try Datadog.SecurityMonitoringSignalRuleCreatePayload.coder.json(value)
                case .cloudConfigurationRuleCreatePayload(let value): try Datadog.CloudConfigurationRuleCreatePayload.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
