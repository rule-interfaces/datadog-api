public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringAWSIdentityCenterIntegrationConfigUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public let integrationType: Datadog.SecurityMonitoringAWSIdentityCenterIntegrationConfigUpdateAttributes.IntegrationType
        public var domain: String?
        public var enabled: Bool?
        public var name: String?
        public var settings: JSON?

        public init(domain: String? = nil, enabled: Bool? = nil, name: String? = nil, settings: JSON? = nil) {
            self.domain = domain
            self.enabled = enabled
            self.name = name
            self.settings = settings
            self.integrationType = .awsIdentityCenter
        }

        private init(integrationType: Datadog.SecurityMonitoringAWSIdentityCenterIntegrationConfigUpdateAttributes.IntegrationType, domain: String?, enabled: Bool?, name: String?, settings: JSON?) {
            self.integrationType = integrationType
            self.domain = domain
            self.enabled = enabled
            self.name = name
            self.settings = settings
        }
    }
}

extension Datadog.SecurityMonitoringAWSIdentityCenterIntegrationConfigUpdateAttributes.IntegrationType {
    public var description: String { rawValue }
}

extension Datadog.SecurityMonitoringAWSIdentityCenterIntegrationConfigUpdateAttributes {
    public enum IntegrationType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case awsIdentityCenter = "AWS_IDENTITY_CENTER"
    }
}
