public import Datadog_Types
public import Datadog_Types_1
public import Datadog_Types_16
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts11.V2.SecurityMonitoring.CloudWorkloadSecurity.AgentEvents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: DatadogContracts11.V2.SecurityMonitoring.CloudWorkloadSecurity.AgentEvents.Search.RequestValues.CallAsFunction
            ) async throws(Datadog.Failure) -> Datadog.CSMThreatsAgentEventsResponse
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.CloudWorkloadSecurity.AgentEvents.Search: HTTP.Interface {}

extension DatadogContracts11.V2.SecurityMonitoring.CloudWorkloadSecurity.AgentEvents.Search.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/security_monitoring/cloud_workload_security/agent_events/search"
        HTTP.Body.json(DatadogContracts11.V2.SecurityMonitoring.CloudWorkloadSecurity.AgentEvents.Search.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.CloudWorkloadSecurity.AgentEvents.Search {
    public enum RequestValues {}
}

extension DatadogContracts11.V2.SecurityMonitoring.CloudWorkloadSecurity.AgentEvents.Search.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var filter: Datadog.CSMThreatsAgentEventsQueryFilter?
        public var options: Datadog.CSMThreatsAgentEventsQueryOptions?
        public var page: Datadog.CSMThreatsAgentEventsQueryPageOptions?
        public var sort: String?

        public init(
            filter: Datadog.CSMThreatsAgentEventsQueryFilter? = nil,
            options: Datadog.CSMThreatsAgentEventsQueryOptions? = nil,
            page: Datadog.CSMThreatsAgentEventsQueryPageOptions? = nil,
            sort: String? = nil
        ) {
            self.filter = filter
            self.options = options
            self.page = page
            self.sort = sort
        }
    }
}
