public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentHealthIssueData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AgentHealthIssueAttributes
        public var id: String
        public let type: Datadog.AgentHealthIssueData.TypeValue

        public init(attributes: Datadog.AgentHealthIssueAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .agentHealthIssues
        }

        private init(attributes: Datadog.AgentHealthIssueAttributes, id: String, type: Datadog.AgentHealthIssueData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.AgentHealthIssueData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AgentHealthIssueData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentHealthIssues = "agent_health_issues"
    }
}
