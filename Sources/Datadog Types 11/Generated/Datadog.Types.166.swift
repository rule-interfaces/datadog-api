public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkWorkload: Hashable, Sendable, JSON.Coded {
        public var concurrency: Int64
        public var inputTokens: Datadog.GpuBenchmarkDistribution
        public var outputTokens: Datadog.GpuBenchmarkDistribution
        public var requestCount: Int64
        public var warmupRequestCount: Int64
        public var dataset: Datadog.GpuBenchmarkWorkloadDataset?
        public var datasetEntries: Int64?
        public var forceMinTokens: Bool?
        public var randomSeed: Int64?
        public var scenario: Datadog.GpuBenchmarkScenario?
        public var turns: Datadog.GpuBenchmarkDistribution?
        public var warmupConcurrency: Int64?

        public init(
            concurrency: Int64,
            inputTokens: Datadog.GpuBenchmarkDistribution,
            outputTokens: Datadog.GpuBenchmarkDistribution,
            requestCount: Int64,
            warmupRequestCount: Int64,
            dataset: Datadog.GpuBenchmarkWorkloadDataset? = nil,
            datasetEntries: Int64? = nil,
            forceMinTokens: Bool? = nil,
            randomSeed: Int64? = nil,
            scenario: Datadog.GpuBenchmarkScenario? = nil,
            turns: Datadog.GpuBenchmarkDistribution? = nil,
            warmupConcurrency: Int64? = nil
        ) {
            self.concurrency = concurrency
            self.inputTokens = inputTokens
            self.outputTokens = outputTokens
            self.requestCount = requestCount
            self.warmupRequestCount = warmupRequestCount
            self.dataset = dataset
            self.datasetEntries = datasetEntries
            self.forceMinTokens = forceMinTokens
            self.randomSeed = randomSeed
            self.scenario = scenario
            self.turns = turns
            self.warmupConcurrency = warmupConcurrency
        }
    }
}
