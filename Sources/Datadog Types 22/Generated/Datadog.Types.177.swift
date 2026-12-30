public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_19
public import Datadog_Types_7
public import JSON

extension Datadog {
    public enum SecurityMonitoringIntegrationConfigCreateAttributes: Hashable, Sendable, JSON.Coded {
        indirect case securityMonitoringGoogleWorkspaceIntegrationConfigCreateAttributes(Datadog.SecurityMonitoringGoogleWorkspaceIntegrationConfigCreateAttributes)
        indirect case securityMonitoringOktaIntegrationConfigCreateAttributes(Datadog.SecurityMonitoringOktaIntegrationConfigCreateAttributes)
        indirect case securityMonitoringEntraIdIntegrationConfigCreateAttributes(Datadog.SecurityMonitoringEntraIdIntegrationConfigCreateAttributes)
        indirect case securityMonitoringAwsIdentityCenterIntegrationConfigCreateAttributes(Datadog.SecurityMonitoringAWSIdentityCenterIntegrationConfigCreateAttributes)
        indirect case securityMonitoringCrowdStrikeIntegrationConfigCreateAttributes(Datadog.SecurityMonitoringCrowdStrikeIntegrationConfigCreateAttributes)
        indirect case securityMonitoringSentinelOneIntegrationConfigCreateAttributes(Datadog.SecurityMonitoringSentinelOneIntegrationConfigCreateAttributes)
        case other(JSON)
    }
}

extension Datadog.SecurityMonitoringIntegrationConfigCreateAttributes {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["integration_type"] == .string("GOOGLE_WORKSPACE") {
                    return .securityMonitoringGoogleWorkspaceIntegrationConfigCreateAttributes(try Datadog.SecurityMonitoringGoogleWorkspaceIntegrationConfigCreateAttributes.coder.parse(json: json))
                }
                if json.isObject && json["integration_type"] == .string("OKTA") {
                    return .securityMonitoringOktaIntegrationConfigCreateAttributes(try Datadog.SecurityMonitoringOktaIntegrationConfigCreateAttributes.coder.parse(json: json))
                }
                if json.isObject && json["integration_type"] == .string("CROWDSTRIKE") {
                    return .securityMonitoringCrowdStrikeIntegrationConfigCreateAttributes(try Datadog.SecurityMonitoringCrowdStrikeIntegrationConfigCreateAttributes.coder.parse(json: json))
                }
                if json.isObject && json["integration_type"] == .string("SENTINELONE") {
                    return .securityMonitoringSentinelOneIntegrationConfigCreateAttributes(try Datadog.SecurityMonitoringSentinelOneIntegrationConfigCreateAttributes.coder.parse(json: json))
                }
                if json.isObject && json["integration_type"] == .string("ENTRA_ID") {
                    return .securityMonitoringEntraIdIntegrationConfigCreateAttributes(try Datadog.SecurityMonitoringEntraIdIntegrationConfigCreateAttributes.coder.parse(json: json))
                }
                if json.isObject && json["integration_type"] == .string("AWS_IDENTITY_CENTER") {
                    return .securityMonitoringAwsIdentityCenterIntegrationConfigCreateAttributes(
                        try Datadog.SecurityMonitoringAWSIdentityCenterIntegrationConfigCreateAttributes.coder.parse(json: json)
                    )
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .securityMonitoringGoogleWorkspaceIntegrationConfigCreateAttributes(let value): try Datadog.SecurityMonitoringGoogleWorkspaceIntegrationConfigCreateAttributes.coder.json(value)
                case .securityMonitoringOktaIntegrationConfigCreateAttributes(let value): try Datadog.SecurityMonitoringOktaIntegrationConfigCreateAttributes.coder.json(value)
                case .securityMonitoringEntraIdIntegrationConfigCreateAttributes(let value): try Datadog.SecurityMonitoringEntraIdIntegrationConfigCreateAttributes.coder.json(value)

                case .securityMonitoringAwsIdentityCenterIntegrationConfigCreateAttributes(let value):
                    try Datadog.SecurityMonitoringAWSIdentityCenterIntegrationConfigCreateAttributes.coder.json(value)

                case .securityMonitoringCrowdStrikeIntegrationConfigCreateAttributes(let value): try Datadog.SecurityMonitoringCrowdStrikeIntegrationConfigCreateAttributes.coder.json(value)
                case .securityMonitoringSentinelOneIntegrationConfigCreateAttributes(let value): try Datadog.SecurityMonitoringSentinelOneIntegrationConfigCreateAttributes.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
