public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GCPUsageCostConfigPostRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var billingAccountId: String
        public var bucketName: String
        public var exportDatasetName: String
        public var exportProjectName: String
        public var serviceAccount: String
        public var cudMetadataConfig: Datadog.GCPCudMetadataConfig?
        public var exportPrefix: String?

        public init(
            billingAccountId: String,
            bucketName: String,
            exportDatasetName: String,
            exportProjectName: String,
            serviceAccount: String,
            cudMetadataConfig: Datadog.GCPCudMetadataConfig? = nil,
            exportPrefix: String? = nil
        ) {
            self.billingAccountId = billingAccountId
            self.bucketName = bucketName
            self.exportDatasetName = exportDatasetName
            self.exportProjectName = exportProjectName
            self.serviceAccount = serviceAccount
            self.cudMetadataConfig = cudMetadataConfig
            self.exportPrefix = exportPrefix
        }
    }
}
