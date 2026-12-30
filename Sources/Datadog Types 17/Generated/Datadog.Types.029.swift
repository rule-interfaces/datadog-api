public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetDeploymentPackageUpgradeV2Create: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.FleetDeploymentPackageUpgradeV2Attributes
        public let type: Datadog.FleetDeploymentPackageUpgradeV2Create.TypeValue

        public init(attributes: Datadog.FleetDeploymentPackageUpgradeV2Attributes) {
            self.attributes = attributes
            self.type = .deployment
        }

        private init(attributes: Datadog.FleetDeploymentPackageUpgradeV2Attributes, type: Datadog.FleetDeploymentPackageUpgradeV2Create.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.FleetDeploymentPackageUpgradeV2Create.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.FleetDeploymentPackageUpgradeV2Create {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deployment
    }
}
