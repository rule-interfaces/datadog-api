public import Datadog_Types_1
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GovernanceInsightsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.GovernanceInsightData]

        public init(data: [Datadog.GovernanceInsightData]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkSweepComparisonResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.GpuBenchmarkSweepComparisonData

        public init(data: Datadog.GpuBenchmarkSweepComparisonData) {
            self.data = data
        }
    }
}
