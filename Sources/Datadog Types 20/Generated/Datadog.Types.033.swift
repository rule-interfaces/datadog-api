public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentGatesListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.DeploymentGateResponseData]?
        public var meta: Datadog.DeploymentGatesListResponseMeta?

        public init(data: [Datadog.DeploymentGateResponseData]? = nil, meta: Datadog.DeploymentGatesListResponseMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
