public import Datadog_Types_1
public import Datadog_Types_24
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DemJourneyResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.DemJourneyResponseData

        public init(data: Datadog.DemJourneyResponseData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentGateRulesResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ListDeploymentRuleResponseData?

        public init(data: Datadog.ListDeploymentRuleResponseData? = nil) {
            self.data = data
        }
    }
}
