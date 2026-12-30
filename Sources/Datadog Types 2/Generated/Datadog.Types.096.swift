public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudInventorySyncConfigAWSRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var awsAccountId: String
        public var destinationBucketName: String
        public var destinationBucketRegion: String
        public var destinationPrefix: String?

        public init(awsAccountId: String, destinationBucketName: String, destinationBucketRegion: String, destinationPrefix: String? = nil) {
            self.awsAccountId = awsAccountId
            self.destinationBucketName = destinationBucketName
            self.destinationBucketRegion = destinationBucketRegion
            self.destinationPrefix = destinationPrefix
        }
    }
}
