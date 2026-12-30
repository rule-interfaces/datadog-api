public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetDeploymentV2Cancel: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.FleetDeploymentV2CancelAttributes
        public var id: String
        public let type: Datadog.FleetDeploymentV2Cancel.TypeValue

        public init(attributes: Datadog.FleetDeploymentV2CancelAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .deployment
        }

        private init(attributes: Datadog.FleetDeploymentV2CancelAttributes, id: String, type: Datadog.FleetDeploymentV2Cancel.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.FleetDeploymentV2Cancel.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.FleetDeploymentV2Cancel {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deployment
    }
}
