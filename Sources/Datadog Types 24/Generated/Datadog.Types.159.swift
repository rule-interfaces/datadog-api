public import Datadog_Types_1
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserAuthorizedClientResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.UserAuthorizedClientData

        public init(data: Datadog.UserAuthorizedClientData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserInvitationsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.UserInvitationResponseData]?

        public init(data: [Datadog.UserInvitationResponseData]? = nil) {
            self.data = data
        }
    }
}
