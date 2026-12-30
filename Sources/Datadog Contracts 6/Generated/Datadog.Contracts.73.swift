public import Datadog_Types
public import Datadog_Types_18
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts6.V2.Csm.Ownership.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Untagged: Untagged.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Datadog.Failure) -> Datadog.OwnershipUntaggedFindingsResponse
        }
    }
}

extension DatadogContracts6.V2.Csm.Ownership.Settings.Untagged: HTTP.Interface {}

extension DatadogContracts6.V2.Csm.Ownership.Settings.Untagged.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/csm/ownership/settings/untagged"
    }
}
