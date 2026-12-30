public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetDeploymentConfigureV2DryRunAttributes: Hashable, Sendable, JSON.Coded {
        public var dryRun: Datadog.FleetDeploymentConfigureV2DryRunResult?
        public var query: String?
        public var totalHosts: Int64?

        public init(dryRun: Datadog.FleetDeploymentConfigureV2DryRunResult? = nil, query: String? = nil, totalHosts: Int64? = nil) {
            self.dryRun = dryRun
            self.query = query
            self.totalHosts = totalHosts
        }
    }
}
