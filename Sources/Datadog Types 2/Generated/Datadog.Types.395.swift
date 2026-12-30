public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateTableRequestDataAttributesFileMetadataOneOfAccessDetailsGcpDetail: Hashable, Sendable, JSON.Coded {
        public var filePath: String
        public var gcpBucketName: String
        public var gcpProjectId: String
        public var gcpServiceAccountEmail: String

        public init(filePath: String, gcpBucketName: String, gcpProjectId: String, gcpServiceAccountEmail: String) {
            self.filePath = filePath
            self.gcpBucketName = gcpBucketName
            self.gcpProjectId = gcpProjectId
            self.gcpServiceAccountEmail = gcpServiceAccountEmail
        }
    }
}
