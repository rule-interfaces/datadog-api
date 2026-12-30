public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleChatDelegatedUserResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.GoogleChatDelegatedUserData

        public init(data: Datadog.GoogleChatDelegatedUserData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleChatOrganizationHandlesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.GoogleChatOrganizationHandleResponseData]

        public init(data: [Datadog.GoogleChatOrganizationHandleResponseData]) {
            self.data = data
        }
    }
}
