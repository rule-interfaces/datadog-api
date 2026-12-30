public import Coder
public import Datadog_Types_1
public import Datadog_Types_11
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkEndpointConfigAttributes: Hashable, Sendable, JSON.Coded {
        public var groups: [Datadog.GpuBenchmarkEndpointConfigGroup]
        public var source: Datadog.GpuBenchmarkEndpointConfigAttributes.Source
        public var capturedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var engine: Datadog.GpuBenchmarkEndpointConfigAttributes.Engine?
        public var engineVersion: String?
        public var model: String?

        public init(
            groups: [Datadog.GpuBenchmarkEndpointConfigGroup],
            source: Datadog.GpuBenchmarkEndpointConfigAttributes.Source,
            capturedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            engine: Datadog.GpuBenchmarkEndpointConfigAttributes.Engine? = nil,
            engineVersion: String? = nil,
            model: String? = nil
        ) {
            self.groups = groups
            self.source = source
            self.capturedAt = capturedAt
            self.engine = engine
            self.engineVersion = engineVersion
            self.model = model
        }
    }
}

extension Datadog.GpuBenchmarkEndpointConfigAttributes.Engine {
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

extension Datadog.GpuBenchmarkEndpointConfigAttributes.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "declared": .declared
            case "baseten_api": .basetenApi
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .declared: "declared"
        case .basetenApi: "baseten_api"
        case .other(let value): value
        }
    }
}

extension Datadog.GpuBenchmarkEndpointConfigAttributes {
    public enum Engine: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case vllm
        case sglang
        case trtllm
        case unknown
        case other(String)
    }
}

extension Datadog.GpuBenchmarkEndpointConfigAttributes {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case declared
        case basetenApi
        case other(String)
    }
}
