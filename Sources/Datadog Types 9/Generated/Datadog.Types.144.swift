public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentHealthHostIssuesAttributes: Hashable, Sendable, JSON.Coded {
        public var issues: [Datadog.AgentHealthHostIssue]

        public init(issues: [Datadog.AgentHealthHostIssue]) {
            self.issues = issues
        }
    }
}
