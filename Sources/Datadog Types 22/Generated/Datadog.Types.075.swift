public import Datadog_Types_1
public import Datadog_Types_16
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SingleEntityContextResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.EntityContextEntity

        public init(data: Datadog.EntityContextEntity) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringRuleProposalResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecurityMonitoringRuleProposalResponseData

        public init(data: Datadog.SecurityMonitoringRuleProposalResponseData) {
            self.data = data
        }
    }
}
