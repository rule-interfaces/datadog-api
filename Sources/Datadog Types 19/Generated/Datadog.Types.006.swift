public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnpublishAppResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.Deployment?

        public init(data: Datadog.Deployment? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TriggerInvestigationResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.TriggerInvestigationResponseData

        public init(data: Datadog.TriggerInvestigationResponseData) {
            self.data = data
        }
    }
}
