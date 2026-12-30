public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScannedAssetMetadataLastSuccess: Hashable, Sendable, JSON.Coded {
        public var env: String?
        public var origin: [String]?
        public var timestamp: String?

        public init(env: String? = nil, origin: [String]? = nil, timestamp: String? = nil) {
            self.env = env
            self.origin = origin
            self.timestamp = timestamp
        }
    }
}
