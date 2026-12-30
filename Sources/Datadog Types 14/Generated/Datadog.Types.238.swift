public import Datadog_Types_1
public import Datadog_Types_7
public import JSON

extension Datadog {
    public enum SecurityMonitoringContentPackStateDetails: Hashable, Sendable, JSON.Coded {
        indirect case securityMonitoringContentPackLogsDetails(Datadog.SecurityMonitoringContentPackLogsDetails)
        indirect case securityMonitoringContentPackThreatIntelDetails(Datadog.SecurityMonitoringContentPackThreatIntelDetails)
        indirect case securityMonitoringContentPackEntityDetails(Datadog.SecurityMonitoringContentPackEntityDetails)
        indirect case securityMonitoringContentPackAuditDetails(Datadog.SecurityMonitoringContentPackAuditDetails)
        indirect case securityMonitoringContentPackAppSecDetails(Datadog.SecurityMonitoringContentPackAppSecDetails)
        indirect case securityMonitoringContentPackVulnerabilityDetails(Datadog.SecurityMonitoringContentPackVulnerabilityDetails)
        indirect case securityMonitoringContentPackOnboardingDetails(Datadog.SecurityMonitoringContentPackOnboardingDetails)
        case other(JSON)
    }
}

extension Datadog.SecurityMonitoringContentPackStateDetails {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("logs") { return .securityMonitoringContentPackLogsDetails(try Datadog.SecurityMonitoringContentPackLogsDetails.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("threat_intel") {
                    return .securityMonitoringContentPackThreatIntelDetails(try Datadog.SecurityMonitoringContentPackThreatIntelDetails.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("vulnerability") {
                    return .securityMonitoringContentPackVulnerabilityDetails(try Datadog.SecurityMonitoringContentPackVulnerabilityDetails.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("entity") {
                    return .securityMonitoringContentPackEntityDetails(try Datadog.SecurityMonitoringContentPackEntityDetails.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("onboarding") {
                    return .securityMonitoringContentPackOnboardingDetails(try Datadog.SecurityMonitoringContentPackOnboardingDetails.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("audit") {
                    return .securityMonitoringContentPackAuditDetails(try Datadog.SecurityMonitoringContentPackAuditDetails.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("appsec") {
                    return .securityMonitoringContentPackAppSecDetails(try Datadog.SecurityMonitoringContentPackAppSecDetails.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .securityMonitoringContentPackLogsDetails(let value): try Datadog.SecurityMonitoringContentPackLogsDetails.coder.json(value)
                case .securityMonitoringContentPackThreatIntelDetails(let value): try Datadog.SecurityMonitoringContentPackThreatIntelDetails.coder.json(value)
                case .securityMonitoringContentPackEntityDetails(let value): try Datadog.SecurityMonitoringContentPackEntityDetails.coder.json(value)
                case .securityMonitoringContentPackAuditDetails(let value): try Datadog.SecurityMonitoringContentPackAuditDetails.coder.json(value)
                case .securityMonitoringContentPackAppSecDetails(let value): try Datadog.SecurityMonitoringContentPackAppSecDetails.coder.json(value)
                case .securityMonitoringContentPackVulnerabilityDetails(let value): try Datadog.SecurityMonitoringContentPackVulnerabilityDetails.coder.json(value)
                case .securityMonitoringContentPackOnboardingDetails(let value): try Datadog.SecurityMonitoringContentPackOnboardingDetails.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
