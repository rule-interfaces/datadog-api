public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenerateCostTagDescriptionResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.GeneratedCostTagDescription

        public init(data: Datadog.GeneratedCostTagDescription) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetDataObservabilityMonitorRunStatusResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.GetDataObservabilityMonitorRunStatusResponseData

        public init(data: Datadog.GetDataObservabilityMonitorRunStatusResponseData) {
            self.data = data
        }
    }
}
