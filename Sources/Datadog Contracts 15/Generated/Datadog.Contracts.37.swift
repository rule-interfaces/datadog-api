public import Coder
public import Datadog_Types
public import Datadog_Types_15
public import Datadog_Types_21
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension DatadogContracts15.V2.Oauth2.Clients {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ScopesRestriction: ScopesRestriction.Interface, Sendable {
        public protocol Interface {
            func get(clientUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure) -> Datadog.OAuthScopesRestrictionResponse
            func create(
                clientUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: DatadogContracts15.V2.Oauth2.Clients.ScopesRestriction.Request.Create
            ) async throws(Datadog.Failure) -> Datadog.OAuthScopesRestrictionResponse
            func delete(clientUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts15.V2.Oauth2.Clients.ScopesRestriction: HTTP.Interface {}

extension DatadogContracts15.V2.Oauth2.Clients.ScopesRestriction.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/oauth2/clients"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "scopes_restriction"
    }
}

extension DatadogContracts15.V2.Oauth2.Clients.ScopesRestriction.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/oauth2/clients"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "scopes_restriction"
        HTTP.Body.json(DatadogContracts15.V2.Oauth2.Clients.ScopesRestriction.Request.Create.self)
    }
}

extension DatadogContracts15.V2.Oauth2.Clients.ScopesRestriction.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/oauth2/clients"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "scopes_restriction"
    }
}

extension DatadogContracts15.V2.Oauth2.Clients.ScopesRestriction {
    public enum Request {}
}

extension DatadogContracts15.V2.Oauth2.Clients.ScopesRestriction.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.UpsertOAuthScopesRestrictionData

        public init(data: Datadog.UpsertOAuthScopesRestrictionData) {
            self.data = data
        }
    }
}
