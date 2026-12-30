public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetDeploymentResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.FleetDeployment?
        public var meta: Datadog.FleetDeploymentResponseMeta?

        public init(data: Datadog.FleetDeployment? = nil, meta: Datadog.FleetDeploymentResponseMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
