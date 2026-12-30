public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetAgentVersionV2: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.FleetAgentVersionV2Attributes
        public var id: String
        public let type: Datadog.FleetAgentVersionV2.TypeValue

        public init(attributes: Datadog.FleetAgentVersionV2Attributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .agentVersion
        }

        private init(attributes: Datadog.FleetAgentVersionV2Attributes, id: String, type: Datadog.FleetAgentVersionV2.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.FleetAgentVersionV2.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.FleetAgentVersionV2 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentVersion = "agent_version"
    }
}
