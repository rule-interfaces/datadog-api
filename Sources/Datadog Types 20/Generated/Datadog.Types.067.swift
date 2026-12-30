public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetDeploymentConfigureV2DryRunResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.FleetDeploymentConfigureV2DryRun

        public init(data: Datadog.FleetDeploymentConfigureV2DryRun) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetDeploymentV2CreateResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.FleetDeploymentV2

        public init(data: Datadog.FleetDeploymentV2) {
            self.data = data
        }
    }
}
