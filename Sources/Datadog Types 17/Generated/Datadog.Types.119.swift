public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var baselineRunId: String?
        public var deployment: Datadog.GpuBenchmarkDeploymentUpdate?
        public var endpoint: Datadog.GpuBenchmarkEndpointUpdate?
        public var gpu: Datadog.GpuBenchmarkGpu?
        public var location: Datadog.GpuBenchmarkLocation?
        public var maxDurationSeconds: Int64?
        public var name: String?
        public var schedule: Datadog.GpuBenchmarkScheduleInput?
        public var tags: [String]?
        public var targets: Datadog.GpuBenchmarkTargets?
        public var workload: Datadog.GpuBenchmarkWorkload?

        public init(
            baselineRunId: String? = nil,
            deployment: Datadog.GpuBenchmarkDeploymentUpdate? = nil,
            endpoint: Datadog.GpuBenchmarkEndpointUpdate? = nil,
            gpu: Datadog.GpuBenchmarkGpu? = nil,
            location: Datadog.GpuBenchmarkLocation? = nil,
            maxDurationSeconds: Int64? = nil,
            name: String? = nil,
            schedule: Datadog.GpuBenchmarkScheduleInput? = nil,
            tags: [String]? = nil,
            targets: Datadog.GpuBenchmarkTargets? = nil,
            workload: Datadog.GpuBenchmarkWorkload? = nil
        ) {
            self.baselineRunId = baselineRunId
            self.deployment = deployment
            self.endpoint = endpoint
            self.gpu = gpu
            self.location = location
            self.maxDurationSeconds = maxDurationSeconds
            self.name = name
            self.schedule = schedule
            self.tags = tags
            self.targets = targets
            self.workload = workload
        }
    }
}
