public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetDeploymentConfigureV2DryRun: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.FleetDeploymentConfigureV2DryRunAttributes
        public var id: String
        public let type: Datadog.FleetDeploymentConfigureV2DryRun.TypeValue

        public init(attributes: Datadog.FleetDeploymentConfigureV2DryRunAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .deployment
        }

        private init(attributes: Datadog.FleetDeploymentConfigureV2DryRunAttributes, id: String, type: Datadog.FleetDeploymentConfigureV2DryRun.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.FleetDeploymentConfigureV2DryRun.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.FleetDeploymentConfigureV2DryRun {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deployment
    }
}
