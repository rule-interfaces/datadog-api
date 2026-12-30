public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetDeploymentV2: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.FleetDeploymentV2Attributes
        public var id: String
        public let type: Datadog.FleetDeploymentV2.TypeValue

        public init(attributes: Datadog.FleetDeploymentV2Attributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .deployment
        }

        private init(attributes: Datadog.FleetDeploymentV2Attributes, id: String, type: Datadog.FleetDeploymentV2.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.FleetDeploymentV2.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.FleetDeploymentV2 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deployment
    }
}
