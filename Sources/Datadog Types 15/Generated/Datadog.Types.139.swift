import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1AWSEventBridgeAccountConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String?
        @Named("eventHubs")
        public var eventHubs: [Datadog.AWSEventBridgeSource]?
        public var tags: [String]?

        public init(accountId: String? = nil, eventHubs: [Datadog.AWSEventBridgeSource]? = nil, tags: [String]? = nil) {
            self.accountId = accountId
            self.eventHubs = eventHubs
            self.tags = tags
        }
    }
}
