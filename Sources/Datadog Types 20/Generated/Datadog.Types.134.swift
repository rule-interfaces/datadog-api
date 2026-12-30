public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetDeployment: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.FleetDeploymentAttributes
        public var id: String
        public let type: Datadog.FleetDeployment.TypeValue

        public init(attributes: Datadog.FleetDeploymentAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .deployment
        }

        private init(attributes: Datadog.FleetDeploymentAttributes, id: String, type: Datadog.FleetDeployment.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.FleetDeployment.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.FleetDeployment {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deployment
    }
}
