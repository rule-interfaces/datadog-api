public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsPatchExperimentV2ResponseDataAttributesConclusion: Hashable, Sendable, JSON.Coded {
        public var decisionReason: String?
        public var outcome: Datadog.ExperimentsPatchExperimentV2ResponseDataAttributesConclusion.Outcome?
        public var summary: String?

        public init(decisionReason: String? = nil, outcome: Datadog.ExperimentsPatchExperimentV2ResponseDataAttributesConclusion.Outcome? = nil, summary: String? = nil) {
            self.decisionReason = decisionReason
            self.outcome = outcome
            self.summary = summary
        }
    }
}

extension Datadog.ExperimentsPatchExperimentV2ResponseDataAttributesConclusion.Outcome {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "POSITIVE": .positive
            case "NEGATIVE": .negative
            case "NEUTRAL": .neutral
            case "INCONCLUSIVE": .inconclusive
            case "MISCONFIGURED": .misconfigured
            case "UNKNOWN": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .positive: "POSITIVE"
        case .negative: "NEGATIVE"
        case .neutral: "NEUTRAL"
        case .inconclusive: "INCONCLUSIVE"
        case .misconfigured: "MISCONFIGURED"
        case .unknown: "UNKNOWN"
        case .other(let value): value
        }
    }
}

extension Datadog.ExperimentsPatchExperimentV2ResponseDataAttributesConclusion {
    public enum Outcome: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case positive
        case negative
        case neutral
        case inconclusive
        case misconfigured
        case unknown
        case other(String)
    }
}
