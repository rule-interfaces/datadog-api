public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudInventorySyncConfigGCPRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var destinationBucketName: String
        public var projectId: String
        public var serviceAccountEmail: String
        public var sourceBucketName: String

        public init(destinationBucketName: String, projectId: String, serviceAccountEmail: String, sourceBucketName: String) {
            self.destinationBucketName = destinationBucketName
            self.projectId = projectId
            self.serviceAccountEmail = serviceAccountEmail
            self.sourceBucketName = sourceBucketName
        }
    }
}
