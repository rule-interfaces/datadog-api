public import Datadog_Types_1
public import Datadog_Types_24
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringDatasetVersionHistoryResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecurityMonitoringDatasetVersionHistoryData

        public init(data: Datadog.SecurityMonitoringDatasetVersionHistoryData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetRuleVersionHistoryResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.GetRuleVersionHistoryData?

        public init(data: Datadog.GetRuleVersionHistoryData? = nil) {
            self.data = data
        }
    }
}
