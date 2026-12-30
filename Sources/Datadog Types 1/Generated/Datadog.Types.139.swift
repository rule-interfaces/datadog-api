public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSEventBridgeDeleteResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var status: String?

        public init(status: String? = nil) {
            self.status = status
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSNewExternalIDResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var externalId: String

        public init(externalId: String) {
            self.externalId = externalId
        }
    }
}
