public import Datadog_Types
public import Datadog_Types_17
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts9.V2.Fleet {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AgentVersions: AgentVersions.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.FleetAgentVersionsV2Response
        }
    }
}

extension DatadogContracts9.V2.Fleet.AgentVersions: HTTP.Interface {}

extension DatadogContracts9.V2.Fleet.AgentVersions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/fleet/agent_versions"
    }
}
