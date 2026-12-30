public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommitmentsCoverageTimeseriesMetric: Hashable, Sendable, JSON.Coded {
        public var provider: Datadog.CommitmentsCoverageTimeseriesMetric.Provider
        public var series: [String: [Double]]
        public var times: [Int64]
        public var unit: Datadog.CommitmentsUnit?

        public init(provider: Datadog.CommitmentsCoverageTimeseriesMetric.Provider, series: [String: [Double]], times: [Int64], unit: Datadog.CommitmentsUnit? = nil) {
            self.provider = provider
            self.series = series
            self.times = times
            self.unit = unit
        }
    }
}

extension Datadog.CommitmentsCoverageTimeseriesMetric.Provider {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "aws": .aws
            case "azure": .azure
            case "gcp": .gcp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aws: "aws"
        case .azure: "azure"
        case .gcp: "gcp"
        case .other(let value): value
        }
    }
}

extension Datadog.CommitmentsCoverageTimeseriesMetric {
    public enum Provider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aws
        case azure
        case gcp
        case other(String)
    }
}
