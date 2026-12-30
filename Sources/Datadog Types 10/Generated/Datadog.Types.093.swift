import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CsmAgentData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.CsmAgentData.TypeValue.datadogAgent)
        public let type: Datadog.CsmAgentData.TypeValue
        public var attributes: Datadog.CsmAgentsAttributes?
        public var id: String?

        public init(attributes: Datadog.CsmAgentsAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .datadogAgent
        }

        private init(type: Datadog.CsmAgentData.TypeValue, attributes: Datadog.CsmAgentsAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.CsmAgentData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CsmAgentData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case datadogAgent = "datadog_agent"
    }
}
