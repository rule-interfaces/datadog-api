public import Coder
public import Datadog_Types_1
public import Datadog_Types_11
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkConfigCapture: Hashable, Sendable, JSON.Coded {
        public var capturedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var engine: Datadog.GpuBenchmarkConfigCapture.Engine
        public var groups: [Datadog.GpuBenchmarkConfigGroup]
        public var status: Datadog.GpuBenchmarkConfigCapture.Status
        public var engineVersion: String?
        public var model: String?

        public init(
            capturedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            engine: Datadog.GpuBenchmarkConfigCapture.Engine,
            groups: [Datadog.GpuBenchmarkConfigGroup],
            status: Datadog.GpuBenchmarkConfigCapture.Status,
            engineVersion: String? = nil,
            model: String? = nil
        ) {
            self.capturedAt = capturedAt
            self.engine = engine
            self.groups = groups
            self.status = status
            self.engineVersion = engineVersion
            self.model = model
        }
    }
}

extension Datadog.GpuBenchmarkConfigCapture.Engine {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "vllm": .vllm
            case "sglang": .sglang
            case "trtllm": .trtllm
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .vllm: "vllm"
        case .sglang: "sglang"
        case .trtllm: "trtllm"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Datadog.GpuBenchmarkConfigCapture.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "complete": .complete
            case "partial": .partial
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .complete: "complete"
        case .partial: "partial"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Datadog.GpuBenchmarkConfigCapture {
    public enum Engine: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case vllm
        case sglang
        case trtllm
        case unknown
        case other(String)
    }
}

extension Datadog.GpuBenchmarkConfigCapture {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case complete
        case partial
        case failed
        case other(String)
    }
}
