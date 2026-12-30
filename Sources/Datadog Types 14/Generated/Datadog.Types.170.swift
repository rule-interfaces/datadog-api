public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringAWSIdentityCenterAWSAccountsAttributes: Hashable, Sendable, JSON.Coded {
        public var awsAccounts: [Datadog.SecurityMonitoringAWSIdentityCenterAWSAccount]
        public var hasValidPrerequisite: Bool
        public var reason: String?

        public init(awsAccounts: [Datadog.SecurityMonitoringAWSIdentityCenterAWSAccount], hasValidPrerequisite: Bool, reason: String? = nil) {
            self.awsAccounts = awsAccounts
            self.hasValidPrerequisite = hasValidPrerequisite
            self.reason = reason
        }
    }
}
