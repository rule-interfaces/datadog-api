public import Datadog_Types
public import Datadog_Types_11
public import Datadog_Types_17
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts4.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IdentityProviders: IdentityProviders.Interface, Sendable {
        public protocol Interface {
            var users: DatadogContracts4.V2.IdentityProviders.Users { get }
            func list() async throws(Datadog.Failure) -> Datadog.IdentityProvidersResponse
            func update(idpId: String, _ request: DatadogContracts4.V2.IdentityProviders.Request.Update) async throws(Datadog.Failure) -> Datadog.IdentityProviderResponse
        }
    }
}

extension DatadogContracts4.V2.IdentityProviders: HTTP.Interface {}

extension DatadogContracts4.V2.IdentityProviders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/identity_providers"
    }
}

extension DatadogContracts4.V2.IdentityProviders.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/identity_providers"
        \.idpId
        HTTP.Body.json(DatadogContracts4.V2.IdentityProviders.Request.Update.self)
    }
}

extension DatadogContracts4.V2.IdentityProviders {
    public enum Request {}
}

extension DatadogContracts4.V2.IdentityProviders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IdentityProviderUpdateData

        public init(data: Datadog.IdentityProviderUpdateData) {
            self.data = data
        }
    }
}
