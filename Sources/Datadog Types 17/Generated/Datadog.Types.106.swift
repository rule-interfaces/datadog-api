public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetAgentV2: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.FleetAgentV2Attributes
        public var id: String
        public let type: Datadog.FleetAgentV2.TypeValue

        public init(attributes: Datadog.FleetAgentV2Attributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .agent
        }

        private init(attributes: Datadog.FleetAgentV2Attributes, id: String, type: Datadog.FleetAgentV2.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.FleetAgentV2.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.FleetAgentV2 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agent
    }
}
