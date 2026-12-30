import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestFileMultipartPresignedUrlsResponse: Hashable, Sendable, JSON.Coded {
        @Named("bucketKey")
        public var bucketKey: String?
        public var multipartPresignedUrlsParams: Datadog.SyntheticsTestFileMultipartPresignedUrlsParams?

        public init(bucketKey: String? = nil, multipartPresignedUrlsParams: Datadog.SyntheticsTestFileMultipartPresignedUrlsParams? = nil) {
            self.bucketKey = bucketKey
            self.multipartPresignedUrlsParams = multipartPresignedUrlsParams
        }
    }
}
