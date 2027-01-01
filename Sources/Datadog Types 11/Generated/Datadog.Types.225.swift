public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkCost: Hashable, Sendable, JSON.Coded {
        public var gpus: [Datadog.GpuBenchmarkCostGpus]
        public var source: Datadog.GpuBenchmarkCost.Source
        public var usdPerHour: Double
        public var usdPerMillionOutputTokens: Double?
        public var usdPerMillionTotalTokens: Double?

        public init(
            gpus: [Datadog.GpuBenchmarkCostGpus],
            source: Datadog.GpuBenchmarkCost.Source,
            usdPerHour: Double,
            usdPerMillionOutputTokens: Double? = nil,
            usdPerMillionTotalTokens: Double? = nil
        ) {
            self.gpus = gpus
            self.source = source
            self.usdPerHour = usdPerHour
            self.usdPerMillionOutputTokens = usdPerMillionOutputTokens
            self.usdPerMillionTotalTokens = usdPerMillionTotalTokens
        }
    }
}

extension Datadog.GpuBenchmarkCost.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "benchmark": .benchmark
            case "cloud_cost_management": .cloudCostManagement
            case "list_price": .listPrice
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .benchmark: "benchmark"
        case .cloudCostManagement: "cloud_cost_management"
        case .listPrice: "list_price"
        case .other(let value): value
        }
    }
}

extension Datadog.GpuBenchmarkCost {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case benchmark
        case cloudCostManagement
        case listPrice
        case other(String)
    }
}
