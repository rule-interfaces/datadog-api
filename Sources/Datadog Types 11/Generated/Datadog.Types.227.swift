public import Coder
public import Datadog_Types_1
public import Datadog_Types_3
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkRunVerdict: Hashable, Sendable, JSON.Coded {
        public var comparability: Datadog.GpuBenchmarkRunVerdict.Comparability
        public var comparedWithRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var crossBenchmark: Bool
        public var metrics: [Datadog.GpuBenchmarkMetricDelta]
        public var source: Datadog.GpuBenchmarkRunVerdict.Source
        public var verdict: Datadog.GpuBenchmarkRunVerdict.Verdict
        public var reason: String?

        public init(
            comparability: Datadog.GpuBenchmarkRunVerdict.Comparability,
            comparedWithRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            crossBenchmark: Bool,
            metrics: [Datadog.GpuBenchmarkMetricDelta],
            source: Datadog.GpuBenchmarkRunVerdict.Source,
            verdict: Datadog.GpuBenchmarkRunVerdict.Verdict,
            reason: String? = nil
        ) {
            self.comparability = comparability
            self.comparedWithRunId = comparedWithRunId
            self.crossBenchmark = crossBenchmark
            self.metrics = metrics
            self.source = source
            self.verdict = verdict
            self.reason = reason
        }
    }
}

extension Datadog.GpuBenchmarkRunVerdict.Comparability {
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

extension Datadog.GpuBenchmarkRunVerdict.Source {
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

extension Datadog.GpuBenchmarkRunVerdict.Verdict {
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

extension Datadog.GpuBenchmarkRunVerdict {
    public enum Comparability: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case comparable
        case settingsChanged
        case sourceChanged
        case other(String)
    }
}

extension Datadog.GpuBenchmarkRunVerdict {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case requested
        case baseline
        case previous
        case other(String)
    }
}

extension Datadog.GpuBenchmarkRunVerdict {
    public enum Verdict: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case improvement
        case regression
        case neutral
        case notComparable
        case other(String)
    }
}
