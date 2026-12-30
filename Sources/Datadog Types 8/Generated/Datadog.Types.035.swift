public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestFileMultipartPresignedUrlsParams: Hashable, Sendable, JSON.Coded {
        public var key: String?
        public var uploadId: String?
        public var urls: [String: String]?

        public init(key: String? = nil, uploadId: String? = nil, urls: [String: String]? = nil) {
            self.key = key
            self.uploadId = uploadId
            self.urls = urls
        }
    }
}
