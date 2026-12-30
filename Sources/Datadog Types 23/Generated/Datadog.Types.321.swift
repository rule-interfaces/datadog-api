public import Datadog_Types_1
public import Datadog_Types_21
public import JSON

extension Datadog {
    public enum ObservabilityPipelineOcsfMapperProcessorMappingMapping: Hashable, Sendable, JSON.Coded {
        indirect case choice(Datadog.ObservabilityPipelineOcsfMapperProcessorMappingMapping.Choice)
        indirect case observabilityPipelineOcsfMappingCustom(Datadog.ObservabilityPipelineOcsfMappingCustom)
        case other(JSON)
    }
}

extension Datadog.ObservabilityPipelineOcsfMapperProcessorMappingMapping.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CloudTrail Account Change": .cloudTrailAccountChange
            case "GCP Cloud Audit CreateBucket": .gcpCloudAuditCreateBucket
            case "GCP Cloud Audit CreateSink": .gcpCloudAuditCreateSink
            case "GCP Cloud Audit SetIamPolicy": .gcpCloudAuditSetIamPolicy
            case "GCP Cloud Audit UpdateSink": .gcpCloudAuditUpdateSink
            case "Github Audit Log API Activity": .githubAuditLogApiActivity
            case "Google Workspace Admin Audit addPrivilege": .googleWorkspaceAdminAuditAddPrivilege
            case "Microsoft 365 Defender Incident": .microsoft365DefenderIncident
            case "Microsoft 365 Defender UserLoggedIn": .microsoft365DefenderUserLoggedIn
            case "Okta System Log Authentication": .oktaSystemLogAuthentication
            case "Palo Alto Networks Firewall Traffic": .paloAltoNetworksFirewallTraffic
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cloudTrailAccountChange: "CloudTrail Account Change"
        case .gcpCloudAuditCreateBucket: "GCP Cloud Audit CreateBucket"
        case .gcpCloudAuditCreateSink: "GCP Cloud Audit CreateSink"
        case .gcpCloudAuditSetIamPolicy: "GCP Cloud Audit SetIamPolicy"
        case .gcpCloudAuditUpdateSink: "GCP Cloud Audit UpdateSink"
        case .githubAuditLogApiActivity: "Github Audit Log API Activity"
        case .googleWorkspaceAdminAuditAddPrivilege: "Google Workspace Admin Audit addPrivilege"
        case .microsoft365DefenderIncident: "Microsoft 365 Defender Incident"
        case .microsoft365DefenderUserLoggedIn: "Microsoft 365 Defender UserLoggedIn"
        case .oktaSystemLogAuthentication: "Okta System Log Authentication"
        case .paloAltoNetworksFirewallTraffic: "Palo Alto Networks Firewall Traffic"
        case .other(let value): value
        }
    }
}

extension Datadog.ObservabilityPipelineOcsfMapperProcessorMappingMapping {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Datadog.has(json, ["mapping", "metadata", "version"]) {
                    return .observabilityPipelineOcsfMappingCustom(try Datadog.ObservabilityPipelineOcsfMappingCustom.coder.parse(json: json))
                }
                if json.isString
                    && [
                        .string("CloudTrail Account Change"),
                        .string("GCP Cloud Audit CreateBucket"),
                        .string("GCP Cloud Audit CreateSink"),
                        .string("GCP Cloud Audit SetIamPolicy"),
                        .string("GCP Cloud Audit UpdateSink"),
                        .string("Github Audit Log API Activity"),
                        .string("Google Workspace Admin Audit addPrivilege"),
                        .string("Microsoft 365 Defender Incident"),
                        .string("Microsoft 365 Defender UserLoggedIn"),
                        .string("Okta System Log Authentication"),
                        .string("Palo Alto Networks Firewall Traffic"),
                    ].contains(json)
                {
                    return .choice(try Datadog.ObservabilityPipelineOcsfMapperProcessorMappingMapping.Choice.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Datadog.ObservabilityPipelineOcsfMapperProcessorMappingMapping.Choice.coder.json(value)
                case .observabilityPipelineOcsfMappingCustom(let value): try Datadog.ObservabilityPipelineOcsfMappingCustom.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Datadog.ObservabilityPipelineOcsfMapperProcessorMappingMapping {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cloudTrailAccountChange
        case gcpCloudAuditCreateBucket
        case gcpCloudAuditCreateSink
        case gcpCloudAuditSetIamPolicy
        case gcpCloudAuditUpdateSink
        case githubAuditLogApiActivity
        case googleWorkspaceAdminAuditAddPrivilege
        case microsoft365DefenderIncident
        case microsoft365DefenderUserLoggedIn
        case oktaSystemLogAuthentication
        case paloAltoNetworksFirewallTraffic
        case other(String)
    }
}
