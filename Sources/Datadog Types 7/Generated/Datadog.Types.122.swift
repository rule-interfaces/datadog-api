public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringAWSIdentityCenterIntegrationConfigCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public let integrationType: Datadog.SecurityMonitoringAWSIdentityCenterIntegrationConfigCreateAttributes.IntegrationType
        public var name: String
        public var settings: JSON?

        public init(domain: String, name: String, settings: JSON? = nil) {
            self.domain = domain
            self.name = name
            self.settings = settings
            self.integrationType = .awsIdentityCenter
        }

        private init(domain: String, integrationType: Datadog.SecurityMonitoringAWSIdentityCenterIntegrationConfigCreateAttributes.IntegrationType, name: String, settings: JSON?) {
            self.domain = domain
            self.integrationType = integrationType
            self.name = name
            self.settings = settings
        }
    }
}

extension Datadog.SecurityMonitoringAWSIdentityCenterIntegrationConfigCreateAttributes.IntegrationType {
    public var description: String { rawValue }
}

extension Datadog.SecurityMonitoringAWSIdentityCenterIntegrationConfigCreateAttributes {
    public enum IntegrationType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case awsIdentityCenter = "AWS_IDENTITY_CENTER"
    }
}
