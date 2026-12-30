public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CsmAgentlessHostData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CsmAgentlessHostAttributes
        public var id: String
        public let type: Datadog.CsmAgentlessHostData.TypeValue

        public init(attributes: Datadog.CsmAgentlessHostAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .agentlessHost
        }

        private init(attributes: Datadog.CsmAgentlessHostAttributes, id: String, type: Datadog.CsmAgentlessHostData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.CsmAgentlessHostData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CsmAgentlessHostData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentlessHost = "agentless_host"
    }
}
