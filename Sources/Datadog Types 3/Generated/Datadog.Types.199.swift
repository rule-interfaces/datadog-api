public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetDeploymentConfigureV2DryRunResult: Hashable, Sendable, JSON.Coded {
        public var configValidated: Bool?
        public var nonUpgradableByReason: [String: Int64]?
        public var nonUpgradableHosts: Int64?

        public init(configValidated: Bool? = nil, nonUpgradableByReason: [String: Int64]? = nil, nonUpgradableHosts: Int64? = nil) {
            self.configValidated = configValidated
            self.nonUpgradableByReason = nonUpgradableByReason
            self.nonUpgradableHosts = nonUpgradableHosts
        }
    }
}
