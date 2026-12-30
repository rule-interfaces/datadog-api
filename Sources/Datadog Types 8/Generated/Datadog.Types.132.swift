import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestRequestBodyFile: Hashable, Sendable, JSON.Coded {
        @Named("bucketKey")
        public var bucketKey: String?
        public var content: String?
        public var encoding: String?
        public var name: String?
        @Named("originalFileName")
        public var originalFileName: String?
        public var size: Int64?
        public var type: String?

        public init(bucketKey: String? = nil, content: String? = nil, encoding: String? = nil, name: String? = nil, originalFileName: String? = nil, size: Int64? = nil, type: String? = nil) {
            self.bucketKey = bucketKey
            self.content = content
            self.encoding = encoding
            self.name = name
            self.originalFileName = originalFileName
            self.size = size
            self.type = type
        }
    }
}
