public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetDeploymentResponseMeta: Hashable, Sendable, JSON.Coded {
        public var hosts: Datadog.FleetDeploymentHostsPage?

        public init(hosts: Datadog.FleetDeploymentHostsPage? = nil) {
            self.hosts = hosts
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExecutionPolicyListResponseMeta: Hashable, Sendable, JSON.Coded {
        public var page: Datadog.ExecutionPolicyListResponsePage

        public init(page: Datadog.ExecutionPolicyListResponsePage) {
            self.page = page
        }
    }
}
