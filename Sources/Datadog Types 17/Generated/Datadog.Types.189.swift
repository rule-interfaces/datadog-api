public import Coder
public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_3
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdBy: String
        public var definitionVersion: Int64
        public var endpoint: Datadog.GpuBenchmarkEndpoint
        public var location: Datadog.GpuBenchmarkLocation
        public var maxDurationSeconds: Int64
        public var name: String
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var workload: Datadog.GpuBenchmarkWorkload
        public var baselineRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var deployment: Datadog.GpuBenchmarkDeployment?
        public var gpu: Datadog.GpuBenchmarkGpu?
        public var schedule: Datadog.GpuBenchmarkSchedule?
        public var tags: [String]?
        public var targets: Datadog.GpuBenchmarkTargets?

        @inline(never)
        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdBy: String,
            definitionVersion: Int64,
            endpoint: Datadog.GpuBenchmarkEndpoint,
            location: Datadog.GpuBenchmarkLocation,
            maxDurationSeconds: Int64,
            name: String,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            workload: Datadog.GpuBenchmarkWorkload,
            baselineRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            deployment: Datadog.GpuBenchmarkDeployment? = nil,
            gpu: Datadog.GpuBenchmarkGpu? = nil,
            schedule: Datadog.GpuBenchmarkSchedule? = nil,
            tags: [String]? = nil,
            targets: Datadog.GpuBenchmarkTargets? = nil
        ) {
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.definitionVersion = definitionVersion
            self.endpoint = endpoint
            self.location = location
            self.maxDurationSeconds = maxDurationSeconds
            self.name = name
            self.updatedAt = updatedAt
            self.workload = workload
            self.baselineRunId = baselineRunId
            self.deployment = deployment
            self.gpu = gpu
            self.schedule = schedule
            self.tags = tags
            self.targets = targets
        }
    }
}
