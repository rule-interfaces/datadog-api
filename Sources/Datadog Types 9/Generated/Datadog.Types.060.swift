public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentHealthIssuesResponseMeta: Hashable, Sendable, JSON.Coded {
        public var page: Datadog.AgentHealthIssuesResponsePage

        public init(page: Datadog.AgentHealthIssuesResponsePage) {
            self.page = page
        }
    }
}
