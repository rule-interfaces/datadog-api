public import Coder
public import Datadog_Types_1
public import Datadog_Types_3
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkRunComparisonAttributes: Hashable, Sendable, JSON.Coded {
        public var comparability: Datadog.GpuBenchmarkRunComparisonAttributes.Comparability
        public var crossBenchmark: Bool
        public var metrics: [Datadog.GpuBenchmarkMetricDelta]
        public var settings: [Datadog.GpuBenchmarkSettingDiff]
        public var source: Datadog.GpuBenchmarkRunComparisonAttributes.Source
        public var verdict: Datadog.GpuBenchmarkRunComparisonAttributes.Verdict
        public var withRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var deploymentSettings: [Datadog.GpuBenchmarkDeploymentSettingDiff]?
        public var verdictReason: String?

        public init(
            comparability: Datadog.GpuBenchmarkRunComparisonAttributes.Comparability,
            crossBenchmark: Bool,
            metrics: [Datadog.GpuBenchmarkMetricDelta],
            settings: [Datadog.GpuBenchmarkSettingDiff],
            source: Datadog.GpuBenchmarkRunComparisonAttributes.Source,
            verdict: Datadog.GpuBenchmarkRunComparisonAttributes.Verdict,
            withRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            deploymentSettings: [Datadog.GpuBenchmarkDeploymentSettingDiff]? = nil,
            verdictReason: String? = nil
        ) {
            self.comparability = comparability
            self.crossBenchmark = crossBenchmark
            self.metrics = metrics
            self.settings = settings
            self.source = source
            self.verdict = verdict
            self.withRunId = withRunId
            self.deploymentSettings = deploymentSettings
            self.verdictReason = verdictReason
        }
    }
}

extension Datadog.GpuBenchmarkRunComparisonAttributes.Comparability {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "comparable": .comparable
            case "settings_changed": .settingsChanged
            case "source_changed": .sourceChanged
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .comparable: "comparable"
        case .settingsChanged: "settings_changed"
        case .sourceChanged: "source_changed"
        case .other(let value): value
        }
    }
}

extension Datadog.GpuBenchmarkRunComparisonAttributes.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "requested": .requested
            case "baseline": .baseline
            case "previous": .previous
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .requested: "requested"
        case .baseline: "baseline"
        case .previous: "previous"
        case .other(let value): value
        }
    }
}

extension Datadog.GpuBenchmarkRunComparisonAttributes.Verdict {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "improvement": .improvement
            case "regression": .regression
            case "neutral": .neutral
            case "not_comparable": .notComparable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .improvement: "improvement"
        case .regression: "regression"
        case .neutral: "neutral"
        case .notComparable: "not_comparable"
        case .other(let value): value
        }
    }
}

extension Datadog.GpuBenchmarkRunComparisonAttributes {
    public enum Comparability: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case comparable
        case settingsChanged
        case sourceChanged
        case other(String)
    }
}

extension Datadog.GpuBenchmarkRunComparisonAttributes {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case requested
        case baseline
        case previous
        case other(String)
    }
}

extension Datadog.GpuBenchmarkRunComparisonAttributes {
    public enum Verdict: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case improvement
        case regression
        case neutral
        case notComparable
        case other(String)
    }
}
