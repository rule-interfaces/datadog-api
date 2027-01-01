public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamNotificationRuleAttributesEmail: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var recipientEmail: String?

        public init(enabled: Bool? = nil, recipientEmail: String? = nil) {
            self.enabled = enabled
            self.recipientEmail = recipientEmail
        }
    }
}
