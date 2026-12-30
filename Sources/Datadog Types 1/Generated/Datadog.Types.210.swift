public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AzureUCConfig: Hashable, Sendable, JSON.Coded {
        public var accountId: String
        public var clientId: String
        public var datasetType: String
        public var exportName: String
        public var exportPath: String
        public var scope: String
        public var status: String
        public var storageAccount: String
        public var storageContainer: String
        public var createdAt: String?
        public var errorMessages: [String]?
        public var id: String?
        public var months: Int32?
        public var statusUpdatedAt: String?
        public var updatedAt: String?

        public init(
            accountId: String,
            clientId: String,
            datasetType: String,
            exportName: String,
            exportPath: String,
            scope: String,
            status: String,
            storageAccount: String,
            storageContainer: String,
            createdAt: String? = nil,
            errorMessages: [String]? = nil,
            id: String? = nil,
            months: Int32? = nil,
            statusUpdatedAt: String? = nil,
            updatedAt: String? = nil
        ) {
            self.accountId = accountId
            self.clientId = clientId
            self.datasetType = datasetType
            self.exportName = exportName
            self.exportPath = exportPath
            self.scope = scope
            self.status = status
            self.storageAccount = storageAccount
            self.storageContainer = storageContainer
            self.createdAt = createdAt
            self.errorMessages = errorMessages
            self.id = id
            self.months = months
            self.statusUpdatedAt = statusUpdatedAt
            self.updatedAt = updatedAt
        }
    }
}
