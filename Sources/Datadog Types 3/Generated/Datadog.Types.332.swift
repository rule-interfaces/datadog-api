public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkConfigSetting: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var source: Datadog.GpuBenchmarkConfigSetting.Source
        public var value: String

        public init(name: String, source: Datadog.GpuBenchmarkConfigSetting.Source, value: String) {
            self.name = name
            self.source = source
            self.value = value
        }
    }
}

extension Datadog.GpuBenchmarkConfigSetting.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "manifest": .manifest
            case "metrics": .metrics
            case "endpoint": .endpoint
            case "declared": .declared
            case "baseten_api": .basetenApi
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .manifest: "manifest"
        case .metrics: "metrics"
        case .endpoint: "endpoint"
        case .declared: "declared"
        case .basetenApi: "baseten_api"
        case .other(let value): value
        }
    }
}

extension Datadog.GpuBenchmarkConfigSetting {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case manifest
        case metrics
        case endpoint
        case declared
        case basetenApi
        case other(String)
    }
}
