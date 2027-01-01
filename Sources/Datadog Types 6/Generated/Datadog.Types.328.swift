public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatchTableRequestDataAttributesFileMetadataOneOfAccessDetailsGcpDetail: Hashable, Sendable, JSON.Coded {
        public var filePath: String?
        public var gcpBucketName: String?
        public var gcpProjectId: String?
        public var gcpServiceAccountEmail: String?

        public init(filePath: String? = nil, gcpBucketName: String? = nil, gcpProjectId: String? = nil, gcpServiceAccountEmail: String? = nil) {
            self.filePath = filePath
            self.gcpBucketName = gcpBucketName
            self.gcpProjectId = gcpProjectId
            self.gcpServiceAccountEmail = gcpServiceAccountEmail
        }
    }
}
