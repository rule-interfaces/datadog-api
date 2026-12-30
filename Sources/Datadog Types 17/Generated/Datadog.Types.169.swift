public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetDeploymentAttributes: Hashable, Sendable, JSON.Coded {
        public var configOperations: [Datadog.FleetDeploymentOperation]?
        public var estimatedEndTimeUnix: Int64?
        public var filterQuery: String?
        public var highLevelStatus: String?
        public var hosts: [Datadog.FleetDeploymentHost]?
        public var packages: [Datadog.FleetDeploymentPackage]?
        public var totalHosts: Int64?

        public init(
            configOperations: [Datadog.FleetDeploymentOperation]? = nil,
            estimatedEndTimeUnix: Int64? = nil,
            filterQuery: String? = nil,
            highLevelStatus: String? = nil,
            hosts: [Datadog.FleetDeploymentHost]? = nil,
            packages: [Datadog.FleetDeploymentPackage]? = nil,
            totalHosts: Int64? = nil
        ) {
            self.configOperations = configOperations
            self.estimatedEndTimeUnix = estimatedEndTimeUnix
            self.filterQuery = filterQuery
            self.highLevelStatus = highLevelStatus
            self.hosts = hosts
            self.packages = packages
            self.totalHosts = totalHosts
        }
    }
}
