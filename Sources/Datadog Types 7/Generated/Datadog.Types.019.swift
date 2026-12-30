public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SlackIntegrationChannelDisplay: Hashable, Sendable, JSON.Coded {
        public var message: Bool?
        public var muteButtons: Bool?
        public var notified: Bool?
        public var snapshot: Bool?
        public var tags: Bool?

        public init(message: Bool? = nil, muteButtons: Bool? = nil, notified: Bool? = nil, snapshot: Bool? = nil, tags: Bool? = nil) {
            self.message = message
            self.muteButtons = muteButtons
            self.notified = notified
            self.snapshot = snapshot
            self.tags = tags
        }
    }
}
