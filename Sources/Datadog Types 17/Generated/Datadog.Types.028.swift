public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetDeploymentConfigureV2Create: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.FleetDeploymentConfigureV2Attributes
        public let type: Datadog.FleetDeploymentConfigureV2Create.TypeValue

        public init(attributes: Datadog.FleetDeploymentConfigureV2Attributes) {
            self.attributes = attributes
            self.type = .deployment
        }

        private init(attributes: Datadog.FleetDeploymentConfigureV2Attributes, type: Datadog.FleetDeploymentConfigureV2Create.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.FleetDeploymentConfigureV2Create.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.FleetDeploymentConfigureV2Create {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deployment
    }
}
