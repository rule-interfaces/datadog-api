import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleChatDelegatedUserData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.GoogleChatDelegatedUserData.TypeValue.googleChatDelegatedUser)
        public let type: Datadog.GoogleChatDelegatedUserData.TypeValue
        public var attributes: Datadog.GoogleChatDelegatedUserAttributes?
        public var id: String?

        public init(attributes: Datadog.GoogleChatDelegatedUserAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .googleChatDelegatedUser
        }

        private init(type: Datadog.GoogleChatDelegatedUserData.TypeValue, attributes: Datadog.GoogleChatDelegatedUserAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.GoogleChatDelegatedUserData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GoogleChatDelegatedUserData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case googleChatDelegatedUser = "google-chat-delegated-user"
    }
}
