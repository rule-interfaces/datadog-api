public import Datadog_Types_1
public import Datadog_Types_20
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentHealthIssuesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.AgentHealthIssueData]
        public var meta: Datadog.AgentHealthIssuesResponseMeta

        public init(data: [Datadog.AgentHealthIssueData], meta: Datadog.AgentHealthIssuesResponseMeta) {
            self.data = data
            self.meta = meta
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentHealthIssueResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AgentHealthIssueData

        public init(data: Datadog.AgentHealthIssueData) {
            self.data = data
        }
    }
}
