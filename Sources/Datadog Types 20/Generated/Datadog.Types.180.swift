public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetAgentDetailV2: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.FleetAgentDetailV2Attributes
        public var id: String
        public let type: Datadog.FleetAgentDetailV2.TypeValue

        @inline(never)
        public init(attributes: Datadog.FleetAgentDetailV2Attributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .agent
        }

        private init(attributes: Datadog.FleetAgentDetailV2Attributes, id: String, type: Datadog.FleetAgentDetailV2.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.FleetAgentDetailV2.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.FleetAgentDetailV2 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agent
    }
}
