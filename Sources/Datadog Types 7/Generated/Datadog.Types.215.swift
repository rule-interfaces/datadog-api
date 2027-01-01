public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringAzureAppRegistration: Hashable, Sendable, JSON.Coded {
        public var clientId: String
        public var errorCount: Int64
        public var resourceCollectionEnabled: Bool
        public var subscriptionCount: Int64
        public var tenantId: String
        public var displayName: String?

        public init(clientId: String, errorCount: Int64, resourceCollectionEnabled: Bool, subscriptionCount: Int64, tenantId: String, displayName: String? = nil) {
            self.clientId = clientId
            self.errorCount = errorCount
            self.resourceCollectionEnabled = resourceCollectionEnabled
            self.subscriptionCount = subscriptionCount
            self.tenantId = tenantId
            self.displayName = displayName
        }
    }
}
