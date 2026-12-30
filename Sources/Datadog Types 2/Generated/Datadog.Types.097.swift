public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudInventorySyncConfigAzureRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var clientId: String
        public var container: String
        public var resourceGroup: String
        public var storageAccount: String
        public var subscriptionId: String
        public var tenantId: String

        public init(clientId: String, container: String, resourceGroup: String, storageAccount: String, subscriptionId: String, tenantId: String) {
            self.clientId = clientId
            self.container = container
            self.resourceGroup = resourceGroup
            self.storageAccount = storageAccount
            self.subscriptionId = subscriptionId
            self.tenantId = tenantId
        }
    }
}
