public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSEventBridgeCreateRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var accountId: String
        public var eventGeneratorName: String
        public var region: String
        public var createEventBus: Bool?

        public init(accountId: String, eventGeneratorName: String, region: String, createEventBus: Bool? = nil) {
            self.accountId = accountId
            self.eventGeneratorName = eventGeneratorName
            self.region = region
            self.createEventBus = createEventBus
        }
    }
}
