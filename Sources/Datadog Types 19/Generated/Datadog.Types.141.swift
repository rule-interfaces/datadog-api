public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringAWSIdentityCenterAWSAccountsData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityMonitoringAWSIdentityCenterAWSAccountsAttributes
        public var id: String
        public let type: Datadog.SecurityMonitoringAWSIdentityCenterAWSAccountsData.TypeValue

        public init(attributes: Datadog.SecurityMonitoringAWSIdentityCenterAWSAccountsAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .awsIdentityCenterAwsAccounts
        }

        private init(attributes: Datadog.SecurityMonitoringAWSIdentityCenterAWSAccountsAttributes, id: String, type: Datadog.SecurityMonitoringAWSIdentityCenterAWSAccountsData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.SecurityMonitoringAWSIdentityCenterAWSAccountsData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityMonitoringAWSIdentityCenterAWSAccountsData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case awsIdentityCenterAwsAccounts = "aws_identity_center_aws_accounts"
    }
}
