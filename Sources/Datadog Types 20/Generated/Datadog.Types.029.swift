public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DashboardUsageResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.DashboardUsage

        public init(data: Datadog.DashboardUsage) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayCaptureOverrideResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AiGatewayCaptureOverrideResponseData

        public init(data: Datadog.AiGatewayCaptureOverrideResponseData) {
            self.data = data
        }
    }
}
