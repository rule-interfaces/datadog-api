public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UCConfigPairDataAttributesConfigsItems: Hashable, Sendable, JSON.Coded {
        public var accountId: String?
        public var clientId: String?
        public var createdAt: String?
        public var datasetType: String?
        public var errorMessages: [String]?
        public var exportName: String?
        public var exportPath: String?
        public var id: String?
        public var months: Int64?
        public var scope: String?
        public var status: String?
        public var statusUpdatedAt: String?
        public var storageAccount: String?
        public var storageContainer: String?
        public var updatedAt: String?

        public init(
            accountId: String? = nil,
            clientId: String? = nil,
            createdAt: String? = nil,
            datasetType: String? = nil,
            errorMessages: [String]? = nil,
            exportName: String? = nil,
            exportPath: String? = nil,
            id: String? = nil,
            months: Int64? = nil,
            scope: String? = nil,
            status: String? = nil,
            statusUpdatedAt: String? = nil,
            storageAccount: String? = nil,
            storageContainer: String? = nil,
            updatedAt: String? = nil
        ) {
            self.accountId = accountId
            self.clientId = clientId
            self.createdAt = createdAt
            self.datasetType = datasetType
            self.errorMessages = errorMessages
            self.exportName = exportName
            self.exportPath = exportPath
            self.id = id
            self.months = months
            self.scope = scope
            self.status = status
            self.statusUpdatedAt = statusUpdatedAt
            self.storageAccount = storageAccount
            self.storageContainer = storageContainer
            self.updatedAt = updatedAt
        }
    }
}
