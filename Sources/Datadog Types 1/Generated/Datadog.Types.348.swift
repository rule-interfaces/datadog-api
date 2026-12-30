public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentTarget: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.AgentTarget.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .agent
        }

        private init(id: String, type: Datadog.AgentTarget.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.AgentTarget.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AgentTarget {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agent
    }
}
