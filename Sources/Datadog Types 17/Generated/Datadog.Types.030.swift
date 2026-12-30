public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetDeploymentV2CancelResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.FleetDeploymentV2Cancel

        public init(data: Datadog.FleetDeploymentV2Cancel) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormPublicationResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.FormPublicationData

        public init(data: Datadog.FormPublicationData) {
            self.data = data
        }
    }
}
