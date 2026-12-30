import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestFileCompleteMultipartUploadPart: Hashable, Sendable, JSON.Coded {
        @Named("ETag")
        public var eTag: String
        @Named("PartNumber")
        public var partNumber: Int64

        public init(eTag: String, partNumber: Int64) {
            self.eTag = eTag
            self.partNumber = partNumber
        }
    }
}
