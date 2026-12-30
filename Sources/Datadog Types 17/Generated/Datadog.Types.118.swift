public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var endpoint: Datadog.GpuBenchmarkEndpointInput
        public var name: String
        public var deployment: Datadog.GpuBenchmarkDeployment?
        public var gpu: Datadog.GpuBenchmarkGpu?
        public var location: Datadog.GpuBenchmarkLocation?
        public var maxDurationSeconds: Int64?
        public var schedule: Datadog.GpuBenchmarkScheduleInput?
        public var tags: [String]?
        public var targets: Datadog.GpuBenchmarkTargets?
        public var workload: Datadog.GpuBenchmarkWorkload?

        public init(
            endpoint: Datadog.GpuBenchmarkEndpointInput,
            name: String,
            deployment: Datadog.GpuBenchmarkDeployment? = nil,
            gpu: Datadog.GpuBenchmarkGpu? = nil,
            location: Datadog.GpuBenchmarkLocation? = nil,
            maxDurationSeconds: Int64? = nil,
            schedule: Datadog.GpuBenchmarkScheduleInput? = nil,
            tags: [String]? = nil,
            targets: Datadog.GpuBenchmarkTargets? = nil,
            workload: Datadog.GpuBenchmarkWorkload? = nil
        ) {
            self.endpoint = endpoint
            self.name = name
            self.deployment = deployment
            self.gpu = gpu
            self.location = location
            self.maxDurationSeconds = maxDurationSeconds
            self.schedule = schedule
            self.tags = tags
            self.targets = targets
            self.workload = workload
        }
    }
}
