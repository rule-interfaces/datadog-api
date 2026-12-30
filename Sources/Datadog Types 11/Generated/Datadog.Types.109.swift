import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleChatOrganizationHandleResponseData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.GoogleChatOrganizationHandleResponseData.TypeValue.googleChatOrganizationHandle)
        public let type: Datadog.GoogleChatOrganizationHandleResponseData.TypeValue
        public var attributes: Datadog.GoogleChatOrganizationHandleResponseAttributes?
        public var id: String?

        public init(attributes: Datadog.GoogleChatOrganizationHandleResponseAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .googleChatOrganizationHandle
        }

        private init(type: Datadog.GoogleChatOrganizationHandleResponseData.TypeValue, attributes: Datadog.GoogleChatOrganizationHandleResponseAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.GoogleChatOrganizationHandleResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GoogleChatOrganizationHandleResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case googleChatOrganizationHandle = "google-chat-organization-handle"
    }
}
