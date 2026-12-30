public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSEventBridgeSource: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var region: String?

        public init(name: String? = nil, region: String? = nil) {
            self.name = name
            self.region = region
        }
    }
}
