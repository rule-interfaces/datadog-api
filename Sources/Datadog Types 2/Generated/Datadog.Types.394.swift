public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateTableRequestDataAttributesFileMetadataOneOfAccessDetailsAzureDetail: Hashable, Sendable, JSON.Coded {
        public var azureClientId: String
        public var azureContainerName: String
        public var azureStorageAccountName: String
        public var azureTenantId: String
        public var filePath: String

        public init(azureClientId: String, azureContainerName: String, azureStorageAccountName: String, azureTenantId: String, filePath: String) {
            self.azureClientId = azureClientId
            self.azureContainerName = azureContainerName
            self.azureStorageAccountName = azureStorageAccountName
            self.azureTenantId = azureTenantId
            self.filePath = filePath
        }
    }
}
