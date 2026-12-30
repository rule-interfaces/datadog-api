public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetDeploymentPackageUpgradeV2Attributes: Hashable, Sendable, JSON.Coded {
        public var filterQuery: String
        public var targetPackages: [Datadog.FleetDeploymentPackage]

        public init(filterQuery: String, targetPackages: [Datadog.FleetDeploymentPackage]) {
            self.filterQuery = filterQuery
            self.targetPackages = targetPackages
        }
    }
}
