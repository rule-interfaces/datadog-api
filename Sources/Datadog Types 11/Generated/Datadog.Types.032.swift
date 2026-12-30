public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleChatTargetAudienceCreateRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.GoogleChatTargetAudienceCreateRequestAttributes
        public let type: Datadog.GoogleChatTargetAudienceCreateRequestData.TypeValue

        public init(attributes: Datadog.GoogleChatTargetAudienceCreateRequestAttributes) {
            self.attributes = attributes
            self.type = .googleChatTargetAudience
        }

        private init(attributes: Datadog.GoogleChatTargetAudienceCreateRequestAttributes, type: Datadog.GoogleChatTargetAudienceCreateRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.GoogleChatTargetAudienceCreateRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GoogleChatTargetAudienceCreateRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case googleChatTargetAudience = "google-chat-target-audience"
    }
}
