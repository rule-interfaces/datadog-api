public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringAWSIdentityCenterAWSAccount: Hashable, Sendable, JSON.Coded {
        public var accountConfigId: String
        public var accountId: String
        public var accountName: String
        public var collectingUsers: Bool
        public var resourceCollectionEnabled: Bool

        public init(accountConfigId: String, accountId: String, accountName: String, collectingUsers: Bool, resourceCollectionEnabled: Bool) {
            self.accountConfigId = accountConfigId
            self.accountId = accountId
            self.accountName = accountName
            self.collectingUsers = collectingUsers
            self.resourceCollectionEnabled = resourceCollectionEnabled
        }
    }
}
