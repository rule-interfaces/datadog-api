public import Datadog_Types
public import Datadog_Types_18
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts16.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OrgGroupPolicyConfigs: OrgGroupPolicyConfigs.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.OrgGroupPolicyConfigListResponse
        }
    }
}

extension DatadogContracts16.V2.OrgGroupPolicyConfigs: HTTP.Interface {}

extension DatadogContracts16.V2.OrgGroupPolicyConfigs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/org_group_policy_configs"
    }
}
