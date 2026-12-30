public import Datadog_Types
public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension DatadogContracts12.V2.Integration.MsTeams.Configuration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UserBinding: UserBinding.Interface, Sendable {
        public protocol Interface {
            func delete(tenantId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts12.V2.Integration.MsTeams.Configuration.UserBinding: HTTP.Interface {}

extension DatadogContracts12.V2.Integration.MsTeams.Configuration.UserBinding.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/integration/ms-teams/configuration/user-binding"
        \.tenantId
    }
}
