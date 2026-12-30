public import Datadog_Types
public import Datadog_Types_22
public import Datadog_Types_24
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts21.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UserInvitations: UserInvitations.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DatadogContracts21.V2.UserInvitations.Request.Create) async throws(Datadog.Failure) -> Datadog.UserInvitationsResponse
            func get(userInvitationUuid: String) async throws(Datadog.Failure) -> Datadog.UserInvitationResponse
        }
    }
}

extension DatadogContracts21.V2.UserInvitations: HTTP.Interface {}

extension DatadogContracts21.V2.UserInvitations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/user_invitations"
        HTTP.Body.json(DatadogContracts21.V2.UserInvitations.Request.Create.self)
    }
}

extension DatadogContracts21.V2.UserInvitations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/user_invitations"
        \.userInvitationUuid
    }
}

extension DatadogContracts21.V2.UserInvitations {
    public enum Request {}
}

extension DatadogContracts21.V2.UserInvitations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.UserInvitationData]

        public init(data: [Datadog.UserInvitationData]) {
            self.data = data
        }
    }
}
