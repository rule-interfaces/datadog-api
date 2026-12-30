import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestFileDownloadResponse: Hashable, Sendable, JSON.Coded {
        public var url: String?

        public init(url: String? = nil) {
            self.url = url
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestFileMultipartPresignedUrlsPart: Hashable, Sendable, JSON.Coded {
        public var md5: String
        @Named("partNumber")
        public var partNumber: Int64

        public init(md5: String, partNumber: Int64) {
            self.md5 = md5
            self.partNumber = partNumber
        }
    }
}
