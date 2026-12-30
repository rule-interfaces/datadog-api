public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetDeploymentsV2Response: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.FleetDeploymentV2]
        public var meta: Datadog.FleetDeploymentsV2ResponseMeta?

        public init(data: [Datadog.FleetDeploymentV2], meta: Datadog.FleetDeploymentsV2ResponseMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
