public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatchTableRequestDataAttributesFileMetadataOneOfAccessDetailsAzureDetail: Hashable, Sendable, JSON.Coded {
        public var azureClientId: String?
        public var azureContainerName: String?
        public var azureStorageAccountName: String?
        public var azureTenantId: String?
        public var filePath: String?

        public init(azureClientId: String? = nil, azureContainerName: String? = nil, azureStorageAccountName: String? = nil, azureTenantId: String? = nil, filePath: String? = nil) {
            self.azureClientId = azureClientId
            self.azureContainerName = azureContainerName
            self.azureStorageAccountName = azureStorageAccountName
            self.azureTenantId = azureTenantId
            self.filePath = filePath
        }
    }
}
