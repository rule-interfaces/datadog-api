public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringIntegrationConfigAttributes: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public var enabled: Bool
        public var integrationType: Datadog.SecurityMonitoringIntegrationConfigAttributes.IntegrationType
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var settings: JSON?
        public var state: Datadog.SecurityMonitoringIntegrationConfigAttributes.State?

        public init(
            domain: String,
            enabled: Bool,
            integrationType: Datadog.SecurityMonitoringIntegrationConfigAttributes.IntegrationType,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            settings: JSON? = nil,
            state: Datadog.SecurityMonitoringIntegrationConfigAttributes.State? = nil
        ) {
            self.domain = domain
            self.enabled = enabled
            self.integrationType = integrationType
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
            self.name = name
            self.settings = settings
            self.state = state
        }
    }
}

extension Datadog.SecurityMonitoringIntegrationConfigAttributes.IntegrationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GOOGLE_WORKSPACE": .googleWorkspace
            case "OKTA": .okta
            case "ENTRA_ID": .entraId
            case "AWS_IDENTITY_CENTER": .awsIdentityCenter
            case "CROWDSTRIKE": .crowdstrike
            case "SENTINELONE": .sentinelone
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .googleWorkspace: "GOOGLE_WORKSPACE"
        case .okta: "OKTA"
        case .entraId: "ENTRA_ID"
        case .awsIdentityCenter: "AWS_IDENTITY_CENTER"
        case .crowdstrike: "CROWDSTRIKE"
        case .sentinelone: "SENTINELONE"
        case .other(let value): value
        }
    }
}

extension Datadog.SecurityMonitoringIntegrationConfigAttributes.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "valid": .valid
            case "invalid": .invalid
            case "initializing": .initializing
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .valid: "valid"
        case .invalid: "invalid"
        case .initializing: "initializing"
        case .other(let value): value
        }
    }
}

extension Datadog.SecurityMonitoringIntegrationConfigAttributes {
    public enum IntegrationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case googleWorkspace
        case okta
        case entraId
        case awsIdentityCenter
        case crowdstrike
        case sentinelone
        case other(String)
    }
}

extension Datadog.SecurityMonitoringIntegrationConfigAttributes {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case valid
        case invalid
        case initializing
        case other(String)
    }
}
