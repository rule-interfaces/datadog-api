public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkScenario: Hashable, Sendable, JSON.Coded {
        public let name: Datadog.GpuBenchmarkScenario.Name
        public var context: Datadog.GpuBenchmarkScenario.Context?
        public var durationSeconds: Int64?

        public init(context: Datadog.GpuBenchmarkScenario.Context? = nil, durationSeconds: Int64? = nil) {
            self.context = context
            self.durationSeconds = durationSeconds
            self.name = .agentx
        }

        private init(name: Datadog.GpuBenchmarkScenario.Name, context: Datadog.GpuBenchmarkScenario.Context?, durationSeconds: Int64?) {
            self.name = name
            self.context = context
            self.durationSeconds = durationSeconds
        }
    }
}

extension Datadog.GpuBenchmarkScenario.Context {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "1m": ._1M
            case "256k": ._256K
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._1M: "1m"
        case ._256K: "256k"
        case .other(let value): value
        }
    }
}

extension Datadog.GpuBenchmarkScenario.Name {
    public var description: String { rawValue }
}

extension Datadog.GpuBenchmarkScenario {
    public enum Context: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _1M
        case _256K
        case other(String)
    }
}

extension Datadog.GpuBenchmarkScenario {
    public enum Name: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentx
    }
}
