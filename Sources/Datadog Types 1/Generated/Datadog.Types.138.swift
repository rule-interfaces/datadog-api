public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSEventBridgeCreateResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var eventSourceName: String?
        public var hasBus: Bool?
        public var region: String?
        public var status: String?

        public init(eventSourceName: String? = nil, hasBus: Bool? = nil, region: String? = nil, status: String? = nil) {
            self.eventSourceName = eventSourceName
            self.hasBus = hasBus
            self.region = region
            self.status = status
        }
    }
}
