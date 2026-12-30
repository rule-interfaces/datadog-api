public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GcpUcConfigResponseDataAttributes: Hashable, Sendable, JSON.Coded {
        public var accountId: String?
        public var bucketName: String?
        public var createdAt: String?
        public var cudMetadataConfig: Datadog.GCPCudMetadataConfig?
        public var cudMetadataErrorCodes: [Int32]?
        public var cudMetadataState: String?
        public var cudMetadataStatusUpdatedAt: String?
        public var dataset: String?
        public var errorMessages: [String]?
        public var exportPrefix: String?
        public var exportProjectName: String?
        public var months: Int64?
        public var projectId: String?
        public var serviceAccount: String?
        public var status: String?
        public var statusUpdatedAt: String?
        public var updatedAt: String?

        public init(
            accountId: String? = nil,
            bucketName: String? = nil,
            createdAt: String? = nil,
            cudMetadataConfig: Datadog.GCPCudMetadataConfig? = nil,
            cudMetadataErrorCodes: [Int32]? = nil,
            cudMetadataState: String? = nil,
            cudMetadataStatusUpdatedAt: String? = nil,
            dataset: String? = nil,
            errorMessages: [String]? = nil,
            exportPrefix: String? = nil,
            exportProjectName: String? = nil,
            months: Int64? = nil,
            projectId: String? = nil,
            serviceAccount: String? = nil,
            status: String? = nil,
            statusUpdatedAt: String? = nil,
            updatedAt: String? = nil
        ) {
            self.accountId = accountId
            self.bucketName = bucketName
            self.createdAt = createdAt
            self.cudMetadataConfig = cudMetadataConfig
            self.cudMetadataErrorCodes = cudMetadataErrorCodes
            self.cudMetadataState = cudMetadataState
            self.cudMetadataStatusUpdatedAt = cudMetadataStatusUpdatedAt
            self.dataset = dataset
            self.errorMessages = errorMessages
            self.exportPrefix = exportPrefix
            self.exportProjectName = exportProjectName
            self.months = months
            self.projectId = projectId
            self.serviceAccount = serviceAccount
            self.status = status
            self.statusUpdatedAt = statusUpdatedAt
            self.updatedAt = updatedAt
        }
    }
}
