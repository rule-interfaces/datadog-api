public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatchTableRequestDataAttributesFileMetadataOneOfAccessDetailsAwsDetail: Hashable, Sendable, JSON.Coded {
        public var awsAccountId: String?
        public var awsBucketName: String?
        public var filePath: String?

        public init(awsAccountId: String? = nil, awsBucketName: String? = nil, filePath: String? = nil) {
            self.awsAccountId = awsAccountId
            self.awsBucketName = awsBucketName
            self.filePath = filePath
        }
    }
}
