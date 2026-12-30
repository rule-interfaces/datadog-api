public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_19
public import Datadog_Types_7
public import JSON

extension Datadog {
    public enum SecurityMonitoringIntegrationConfigUpdateAttributes: Hashable, Sendable, JSON.Coded {
        indirect case securityMonitoringGoogleWorkspaceIntegrationConfigUpdateAttributes(Datadog.SecurityMonitoringGoogleWorkspaceIntegrationConfigUpdateAttributes)
        indirect case securityMonitoringOktaIntegrationConfigUpdateAttributes(Datadog.SecurityMonitoringOktaIntegrationConfigUpdateAttributes)
        indirect case securityMonitoringEntraIdIntegrationConfigUpdateAttributes(Datadog.SecurityMonitoringEntraIdIntegrationConfigUpdateAttributes)
        indirect case securityMonitoringAwsIdentityCenterIntegrationConfigUpdateAttributes(Datadog.SecurityMonitoringAWSIdentityCenterIntegrationConfigUpdateAttributes)
        indirect case securityMonitoringCrowdStrikeIntegrationConfigUpdateAttributes(Datadog.SecurityMonitoringCrowdStrikeIntegrationConfigUpdateAttributes)
        indirect case securityMonitoringSentinelOneIntegrationConfigUpdateAttributes(Datadog.SecurityMonitoringSentinelOneIntegrationConfigUpdateAttributes)
        case other(JSON)
    }
}

extension Datadog.SecurityMonitoringIntegrationConfigUpdateAttributes {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["integration_type"] == .string("GOOGLE_WORKSPACE") {
                    return .securityMonitoringGoogleWorkspaceIntegrationConfigUpdateAttributes(try Datadog.SecurityMonitoringGoogleWorkspaceIntegrationConfigUpdateAttributes.coder.parse(json: json))
                }
                if json.isObject && json["integration_type"] == .string("OKTA") {
                    return .securityMonitoringOktaIntegrationConfigUpdateAttributes(try Datadog.SecurityMonitoringOktaIntegrationConfigUpdateAttributes.coder.parse(json: json))
                }
                if json.isObject && json["integration_type"] == .string("ENTRA_ID") {
                    return .securityMonitoringEntraIdIntegrationConfigUpdateAttributes(try Datadog.SecurityMonitoringEntraIdIntegrationConfigUpdateAttributes.coder.parse(json: json))
                }
                if json.isObject && json["integration_type"] == .string("AWS_IDENTITY_CENTER") {
                    return .securityMonitoringAwsIdentityCenterIntegrationConfigUpdateAttributes(
                        try Datadog.SecurityMonitoringAWSIdentityCenterIntegrationConfigUpdateAttributes.coder.parse(json: json)
                    )
                }
                if json.isObject && json["integration_type"] == .string("CROWDSTRIKE") {
                    return .securityMonitoringCrowdStrikeIntegrationConfigUpdateAttributes(try Datadog.SecurityMonitoringCrowdStrikeIntegrationConfigUpdateAttributes.coder.parse(json: json))
                }
                if json.isObject && json["integration_type"] == .string("SENTINELONE") {
                    return .securityMonitoringSentinelOneIntegrationConfigUpdateAttributes(try Datadog.SecurityMonitoringSentinelOneIntegrationConfigUpdateAttributes.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .securityMonitoringGoogleWorkspaceIntegrationConfigUpdateAttributes(let value): try Datadog.SecurityMonitoringGoogleWorkspaceIntegrationConfigUpdateAttributes.coder.json(value)
                case .securityMonitoringOktaIntegrationConfigUpdateAttributes(let value): try Datadog.SecurityMonitoringOktaIntegrationConfigUpdateAttributes.coder.json(value)
                case .securityMonitoringEntraIdIntegrationConfigUpdateAttributes(let value): try Datadog.SecurityMonitoringEntraIdIntegrationConfigUpdateAttributes.coder.json(value)

                case .securityMonitoringAwsIdentityCenterIntegrationConfigUpdateAttributes(let value):
                    try Datadog.SecurityMonitoringAWSIdentityCenterIntegrationConfigUpdateAttributes.coder.json(value)

                case .securityMonitoringCrowdStrikeIntegrationConfigUpdateAttributes(let value): try Datadog.SecurityMonitoringCrowdStrikeIntegrationConfigUpdateAttributes.coder.json(value)
                case .securityMonitoringSentinelOneIntegrationConfigUpdateAttributes(let value): try Datadog.SecurityMonitoringSentinelOneIntegrationConfigUpdateAttributes.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
