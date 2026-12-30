public import Coder
public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_17
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkSweepStep: Hashable, Sendable, JSON.Coded {
        public var concurrency: Int64
        public var runId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var status: Datadog.GpuBenchmarkSweepStep.Status
        public var cost: Datadog.GpuBenchmarkCost?
        public var gpuCount: Int64?
        public var passed: Bool?
        public var summary: Datadog.GpuBenchmarkRunSummary?

        public init(
            concurrency: Int64,
            runId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            status: Datadog.GpuBenchmarkSweepStep.Status,
            cost: Datadog.GpuBenchmarkCost? = nil,
            gpuCount: Int64? = nil,
            passed: Bool? = nil,
            summary: Datadog.GpuBenchmarkRunSummary? = nil
        ) {
            self.concurrency = concurrency
            self.runId = runId
            self.status = status
            self.cost = cost
            self.gpuCount = gpuCount
            self.passed = passed
            self.summary = summary
        }
    }
}

extension Datadog.GpuBenchmarkSweepStep.Status {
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

extension Datadog.GpuBenchmarkSweepStep {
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
