public import Datadog_Types
public import Datadog_Types_23
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts2.V2.Dashboard {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Shared: Shared.Interface, Sendable {
        public protocol Interface {
            var secureEmbed: DatadogContracts2.V2.Dashboard.Shared.SecureEmbed { get }
            func list(dashboardId: String) async throws(Datadog.Failure) -> Datadog.ListSharedDashboardsResponse
        }
    }
}

extension DatadogContracts2.V2.Dashboard.Shared: HTTP.Interface {}

extension DatadogContracts2.V2.Dashboard.Shared.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/dashboard"
        \.dashboardId
        "shared"
    }
}
