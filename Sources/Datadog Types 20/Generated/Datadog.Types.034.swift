public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentGateResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.DeploymentGateResponseData?

        public init(data: Datadog.DeploymentGateResponseData? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DORADeploymentsListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.DORADeploymentObject]?

        public init(data: [Datadog.DORADeploymentObject]? = nil) {
            self.data = data
        }
    }
}
