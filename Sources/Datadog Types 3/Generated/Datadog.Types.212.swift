public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkMetricDelta: Hashable, Sendable, JSON.Coded {
        public var higherIsBetter: Bool
        public var metric: String
        public var base: Double?
        public var better: Bool?
        public var deltaPct: Double?
        public var pValue: Double?
        public var significance: Datadog.GpuBenchmarkMetricDelta.Significance?
        public var value: Double?

        public init(
            higherIsBetter: Bool,
            metric: String,
            base: Double? = nil,
            better: Bool? = nil,
            deltaPct: Double? = nil,
            pValue: Double? = nil,
            significance: Datadog.GpuBenchmarkMetricDelta.Significance? = nil,
            value: Double? = nil
        ) {
            self.higherIsBetter = higherIsBetter
            self.metric = metric
            self.base = base
            self.better = better
            self.deltaPct = deltaPct
            self.pValue = pValue
            self.significance = significance
            self.value = value
        }
    }
}

extension Datadog.GpuBenchmarkMetricDelta.Significance {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "significant": .significant
            case "within_noise": .withinNoise
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .significant: "significant"
        case .withinNoise: "within_noise"
        case .other(let value): value
        }
    }
}

extension Datadog.GpuBenchmarkMetricDelta {
    public enum Significance: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case significant
        case withinNoise
        case other(String)
    }
}
