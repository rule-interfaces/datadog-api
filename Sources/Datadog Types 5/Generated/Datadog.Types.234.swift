public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NebiusCloudCostCollectionIntegrationDataflowSettingsResponse: Hashable, Sendable, JSON.Coded {
        public var accessKeyId: String?
        public var bucketName: String?
        public var bucketPrefixPath: String?
        public var bucketRegion: String?

        public init(accessKeyId: String? = nil, bucketName: String? = nil, bucketPrefixPath: String? = nil, bucketRegion: String? = nil) {
            self.accessKeyId = accessKeyId
            self.bucketName = bucketName
            self.bucketPrefixPath = bucketPrefixPath
            self.bucketRegion = bucketRegion
        }
    }
}
