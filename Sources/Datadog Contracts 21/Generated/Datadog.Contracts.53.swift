public import Datadog_Types
public import Datadog_Types_15
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts21.V2.Workflows.Instances {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cancel: Cancel.Interface, Sendable {
        public protocol Interface {
            func replace(workflowId: String, instanceId: String) async throws(Datadog.Failure) -> Datadog.WorklflowCancelInstanceResponse
        }
    }
}

extension DatadogContracts21.V2.Workflows.Instances.Cancel: HTTP.Interface {}

extension DatadogContracts21.V2.Workflows.Instances.Cancel.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/workflows"
        \.workflowId
        "instances"
        \.instanceId
        "cancel"
    }
}
