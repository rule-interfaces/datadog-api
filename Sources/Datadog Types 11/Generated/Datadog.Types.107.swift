import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleChatAppNamedSpaceResponseData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.GoogleChatAppNamedSpaceResponseData.TypeValue.googleChatAppNamedSpace)
        public let type: Datadog.GoogleChatAppNamedSpaceResponseData.TypeValue
        public var attributes: Datadog.GoogleChatAppNamedSpaceResponseAttributes?
        public var id: String?

        public init(attributes: Datadog.GoogleChatAppNamedSpaceResponseAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .googleChatAppNamedSpace
        }

        private init(type: Datadog.GoogleChatAppNamedSpaceResponseData.TypeValue, attributes: Datadog.GoogleChatAppNamedSpaceResponseAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.GoogleChatAppNamedSpaceResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GoogleChatAppNamedSpaceResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case googleChatAppNamedSpace = "google-chat-app-named-space"
    }
}
