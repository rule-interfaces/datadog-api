public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetDeploymentConfigureV2Attributes: Hashable, Sendable, JSON.Coded {
        public var configOperations: [Datadog.FleetDeploymentOperation]
        public var filterQuery: String
        public var dryRun: Bool?
        public var targetPackages: [Datadog.FleetDeploymentConfigureV2Package]?

        public init(configOperations: [Datadog.FleetDeploymentOperation], filterQuery: String, dryRun: Bool? = nil, targetPackages: [Datadog.FleetDeploymentConfigureV2Package]? = nil) {
            self.configOperations = configOperations
            self.filterQuery = filterQuery
            self.dryRun = dryRun
            self.targetPackages = targetPackages
        }
    }
}
