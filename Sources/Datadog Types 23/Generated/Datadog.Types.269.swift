public import Coder
public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_17
public import Datadog_Types_21
public import Datadog_Types_3
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkRunAttributes: Hashable, Sendable, JSON.Coded {
        public var benchmarkId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdBy: String
        public var definitionVersion: Int64
        public var endpoint: Datadog.GpuBenchmarkEndpoint
        public var location: Datadog.GpuBenchmarkLocation
        public var maxDurationSeconds: Int64
        public var status: Datadog.GpuBenchmarkRunAttributes.Status
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var workload: Datadog.GpuBenchmarkWorkload
        public var cancelRequestedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var cost: Datadog.GpuBenchmarkCost?
        public var deployment: Datadog.GpuBenchmarkDeployment?
        public var deploymentConfig: Datadog.GpuBenchmarkDeploymentConfig?
        public var finishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var gpu: Datadog.GpuBenchmarkGpu?
        public var importedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var reason: String?
        public var source: Datadog.GpuBenchmarkRunAttributes.Source?
        public var summary: Datadog.GpuBenchmarkRunSummary?
        public var sweepId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var tags: [String]?
        public var targets: Datadog.GpuBenchmarkTargets?
        public var verdict: Datadog.GpuBenchmarkRunVerdict?

        @inline(never)
        public init(
            benchmarkId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdBy: String,
            definitionVersion: Int64,
            endpoint: Datadog.GpuBenchmarkEndpoint,
            location: Datadog.GpuBenchmarkLocation,
            maxDurationSeconds: Int64,
            status: Datadog.GpuBenchmarkRunAttributes.Status,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            workload: Datadog.GpuBenchmarkWorkload,
            cancelRequestedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            cost: Datadog.GpuBenchmarkCost? = nil,
            deployment: Datadog.GpuBenchmarkDeployment? = nil,
            deploymentConfig: Datadog.GpuBenchmarkDeploymentConfig? = nil,
            finishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            gpu: Datadog.GpuBenchmarkGpu? = nil,
            importedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            reason: String? = nil,
            source: Datadog.GpuBenchmarkRunAttributes.Source? = nil,
            summary: Datadog.GpuBenchmarkRunSummary? = nil,
            sweepId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            tags: [String]? = nil,
            targets: Datadog.GpuBenchmarkTargets? = nil,
            verdict: Datadog.GpuBenchmarkRunVerdict? = nil
        ) {
            self.benchmarkId = benchmarkId
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.definitionVersion = definitionVersion
            self.endpoint = endpoint
            self.location = location
            self.maxDurationSeconds = maxDurationSeconds
            self.status = status
            self.updatedAt = updatedAt
            self.workload = workload
            self.cancelRequestedAt = cancelRequestedAt
            self.cost = cost
            self.deployment = deployment
            self.deploymentConfig = deploymentConfig
            self.finishedAt = finishedAt
            self.gpu = gpu
            self.importedAt = importedAt
            self.reason = reason
            self.source = source
            self.summary = summary
            self.sweepId = sweepId
            self.tags = tags
            self.targets = targets
            self.verdict = verdict
        }
    }
}

extension Datadog.GpuBenchmarkRunAttributes.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "datadog": .datadog
            case "cluster": .cluster
            case "imported": .imported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .datadog: "datadog"
        case .cluster: "cluster"
        case .imported: "imported"
        case .other(let value): value
        }
    }
}

extension Datadog.GpuBenchmarkRunAttributes.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "queued": .queued
            case "applying": .applying
            case "running": .running
            case "collecting": .collecting
            case "completed": .completed
            case "cancelled": .cancelled
            case "failed": .failed
            case "invalid": .invalid
            case "timeout": .timeout
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .queued: "queued"
        case .applying: "applying"
        case .running: "running"
        case .collecting: "collecting"
        case .completed: "completed"
        case .cancelled: "cancelled"
        case .failed: "failed"
        case .invalid: "invalid"
        case .timeout: "timeout"
        case .other(let value): value
        }
    }
}

extension Datadog.GpuBenchmarkRunAttributes {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case datadog
        case cluster
        case imported
        case other(String)
    }
}

extension Datadog.GpuBenchmarkRunAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case queued
        case applying
        case running
        case collecting
        case completed
        case cancelled
        case failed
        case invalid
        case timeout
        case other(String)
    }
}
