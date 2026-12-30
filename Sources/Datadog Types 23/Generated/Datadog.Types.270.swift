public import Coder
public import Datadog_Types_1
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
    public struct GpuBenchmarkSweepAttributes: Hashable, Sendable, JSON.Coded {
        public var benchmarkId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdBy: String
        public var definitionVersion: Int64
        public var goodputThreshold: Double
        public var kind: Datadog.GpuBenchmarkSweepAttributes.Kind
        public var status: Datadog.GpuBenchmarkSweepAttributes.Status
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var cancelRequestedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var concurrencyLevels: [Int64]?
        public var finishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var maxConcurrency: Int64?
        public var minConcurrency: Int64?
        public var reason: String?
        public var result: Datadog.GpuBenchmarkSweepResult?
        public var steps: [Datadog.GpuBenchmarkSweepStep]?
        public var targets: Datadog.GpuBenchmarkTargets?

        public init(
            benchmarkId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdBy: String,
            definitionVersion: Int64,
            goodputThreshold: Double,
            kind: Datadog.GpuBenchmarkSweepAttributes.Kind,
            status: Datadog.GpuBenchmarkSweepAttributes.Status,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            cancelRequestedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            concurrencyLevels: [Int64]? = nil,
            finishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            maxConcurrency: Int64? = nil,
            minConcurrency: Int64? = nil,
            reason: String? = nil,
            result: Datadog.GpuBenchmarkSweepResult? = nil,
            steps: [Datadog.GpuBenchmarkSweepStep]? = nil,
            targets: Datadog.GpuBenchmarkTargets? = nil
        ) {
            self.benchmarkId = benchmarkId
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.definitionVersion = definitionVersion
            self.goodputThreshold = goodputThreshold
            self.kind = kind
            self.status = status
            self.updatedAt = updatedAt
            self.cancelRequestedAt = cancelRequestedAt
            self.concurrencyLevels = concurrencyLevels
            self.finishedAt = finishedAt
            self.maxConcurrency = maxConcurrency
            self.minConcurrency = minConcurrency
            self.reason = reason
            self.result = result
            self.steps = steps
            self.targets = targets
        }
    }
}

extension Datadog.GpuBenchmarkSweepAttributes.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "search": .search
            case "curve": .curve
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .search: "search"
        case .curve: "curve"
        case .other(let value): value
        }
    }
}

extension Datadog.GpuBenchmarkSweepAttributes.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "queued": .queued
            case "running": .running
            case "completed": .completed
            case "cancelled": .cancelled
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .queued: "queued"
        case .running: "running"
        case .completed: "completed"
        case .cancelled: "cancelled"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Datadog.GpuBenchmarkSweepAttributes {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case search
        case curve
        case other(String)
    }
}

extension Datadog.GpuBenchmarkSweepAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case queued
        case running
        case completed
        case cancelled
        case failed
        case other(String)
    }
}
