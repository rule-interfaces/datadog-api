public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleChatTargetAudienceUpdateRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.GoogleChatTargetAudienceUpdateRequestAttributes
        public let type: Datadog.GoogleChatTargetAudienceUpdateRequestData.TypeValue

        public init(attributes: Datadog.GoogleChatTargetAudienceUpdateRequestAttributes) {
            self.attributes = attributes
            self.type = .googleChatTargetAudience
        }

        private init(attributes: Datadog.GoogleChatTargetAudienceUpdateRequestAttributes, type: Datadog.GoogleChatTargetAudienceUpdateRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.GoogleChatTargetAudienceUpdateRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GoogleChatTargetAudienceUpdateRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case googleChatTargetAudience = "google-chat-target-audience"
    }
}
