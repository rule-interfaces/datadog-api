public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestResultFileRef: Hashable, Sendable, JSON.Coded {
        public var bucketKey: String?
        public var encoding: String?
        public var name: String?
        public var size: Int64?
        public var type: String?

        public init(bucketKey: String? = nil, encoding: String? = nil, name: String? = nil, size: Int64? = nil, type: String? = nil) {
            self.bucketKey = bucketKey
            self.encoding = encoding
            self.name = name
            self.size = size
            self.type = type
        }
    }
}
