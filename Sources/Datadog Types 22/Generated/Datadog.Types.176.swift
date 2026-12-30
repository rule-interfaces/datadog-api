public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_19
public import Datadog_Types_7
public import JSON

extension Datadog {
    public enum SecurityMonitoringIntegrationCredentialsValidateAttributes: Hashable, Sendable, JSON.Coded {
        indirect case securityMonitoringGoogleWorkspaceIntegrationCredentialsValidateAttributes(Datadog.SecurityMonitoringGoogleWorkspaceIntegrationCredentialsValidateAttributes)
        indirect case securityMonitoringOktaIntegrationCredentialsValidateAttributes(Datadog.SecurityMonitoringOktaIntegrationCredentialsValidateAttributes)
        indirect case securityMonitoringEntraIdIntegrationCredentialsValidateAttributes(Datadog.SecurityMonitoringEntraIdIntegrationCredentialsValidateAttributes)
        indirect case securityMonitoringCrowdStrikeIntegrationCredentialsValidateAttributes(Datadog.SecurityMonitoringCrowdStrikeIntegrationCredentialsValidateAttributes)
        indirect case securityMonitoringSentinelOneIntegrationCredentialsValidateAttributes(Datadog.SecurityMonitoringSentinelOneIntegrationCredentialsValidateAttributes)
        case other(JSON)
    }
}

extension Datadog.SecurityMonitoringIntegrationCredentialsValidateAttributes {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["integration_type"] == .string("GOOGLE_WORKSPACE") {
                    return .securityMonitoringGoogleWorkspaceIntegrationCredentialsValidateAttributes(
                        try Datadog.SecurityMonitoringGoogleWorkspaceIntegrationCredentialsValidateAttributes.coder.parse(json: json)
                    )
                }
                if json.isObject && json["integration_type"] == .string("OKTA") {
                    return .securityMonitoringOktaIntegrationCredentialsValidateAttributes(try Datadog.SecurityMonitoringOktaIntegrationCredentialsValidateAttributes.coder.parse(json: json))
                }
                if json.isObject && json["integration_type"] == .string("CROWDSTRIKE") {
                    return .securityMonitoringCrowdStrikeIntegrationCredentialsValidateAttributes(
                        try Datadog.SecurityMonitoringCrowdStrikeIntegrationCredentialsValidateAttributes.coder.parse(json: json)
                    )
                }
                if json.isObject && json["integration_type"] == .string("SENTINELONE") {
                    return .securityMonitoringSentinelOneIntegrationCredentialsValidateAttributes(
                        try Datadog.SecurityMonitoringSentinelOneIntegrationCredentialsValidateAttributes.coder.parse(json: json)
                    )
                }
                if json.isObject && json["integration_type"] == .string("ENTRA_ID") {
                    return .securityMonitoringEntraIdIntegrationCredentialsValidateAttributes(try Datadog.SecurityMonitoringEntraIdIntegrationCredentialsValidateAttributes.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .securityMonitoringGoogleWorkspaceIntegrationCredentialsValidateAttributes(let value):
                    try Datadog.SecurityMonitoringGoogleWorkspaceIntegrationCredentialsValidateAttributes.coder.json(value)

                case .securityMonitoringOktaIntegrationCredentialsValidateAttributes(let value): try Datadog.SecurityMonitoringOktaIntegrationCredentialsValidateAttributes.coder.json(value)
                case .securityMonitoringEntraIdIntegrationCredentialsValidateAttributes(let value): try Datadog.SecurityMonitoringEntraIdIntegrationCredentialsValidateAttributes.coder.json(value)

                case .securityMonitoringCrowdStrikeIntegrationCredentialsValidateAttributes(let value):
                    try Datadog.SecurityMonitoringCrowdStrikeIntegrationCredentialsValidateAttributes.coder.json(value)

                case .securityMonitoringSentinelOneIntegrationCredentialsValidateAttributes(let value):
                    try Datadog.SecurityMonitoringSentinelOneIntegrationCredentialsValidateAttributes.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}
