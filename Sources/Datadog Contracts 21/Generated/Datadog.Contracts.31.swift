public import Datadog_Types
public import Datadog_Types_9
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts21.V2.Users.Relationships {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IdentityProviders: IdentityProviders.Interface, Sendable {
        public protocol Interface {
            func update(userId: String, _ request: DatadogContracts21.V2.Users.Relationships.IdentityProviders.Request.Update) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts21.V2.Users.Relationships.IdentityProviders: HTTP.Interface {}

extension DatadogContracts21.V2.Users.Relationships.IdentityProviders.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/users"
        \.userId
        "relationships/identity_providers"
        HTTP.Body.json(DatadogContracts21.V2.Users.Relationships.IdentityProviders.Request.Update.self)
    }
}

extension DatadogContracts21.V2.Users.Relationships.IdentityProviders {
    public enum Request {}
}

extension DatadogContracts21.V2.Users.Relationships.IdentityProviders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.UserRelationshipIdentityProviderData]

        public init(data: [Datadog.UserRelationshipIdentityProviderData]) {
            self.data = data
        }
    }
}
