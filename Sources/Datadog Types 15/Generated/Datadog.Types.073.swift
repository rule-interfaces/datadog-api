public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentHealthHostIssuesData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AgentHealthHostIssuesAttributes
        public var id: String
        public let type: Datadog.AgentHealthHostIssuesData.TypeValue

        public init(attributes: Datadog.AgentHealthHostIssuesAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .agentHealthIssues
        }

        private init(attributes: Datadog.AgentHealthHostIssuesAttributes, id: String, type: Datadog.AgentHealthHostIssuesData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.AgentHealthHostIssuesData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AgentHealthHostIssuesData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentHealthIssues = "agent_health_issues"
    }
}
