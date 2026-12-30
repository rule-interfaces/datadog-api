import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleChatTargetAudienceData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.GoogleChatTargetAudienceData.TypeValue.googleChatTargetAudience)
        public let type: Datadog.GoogleChatTargetAudienceData.TypeValue
        public var attributes: Datadog.GoogleChatTargetAudienceAttributes?
        public var id: String?

        public init(attributes: Datadog.GoogleChatTargetAudienceAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .googleChatTargetAudience
        }

        private init(type: Datadog.GoogleChatTargetAudienceData.TypeValue, attributes: Datadog.GoogleChatTargetAudienceAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.GoogleChatTargetAudienceData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GoogleChatTargetAudienceData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case googleChatTargetAudience = "google-chat-target-audience"
    }
}
