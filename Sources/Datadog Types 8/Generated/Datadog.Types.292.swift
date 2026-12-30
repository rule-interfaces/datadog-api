public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimeseriesAnomalyInvestigationTagAnalysis: Hashable, Sendable, JSON.Coded {
        public var status: Datadog.TimeseriesAnomalyInvestigationTagAnalysis.Status
        public var analyzedTagKeys: [String]?
        public var tagKeysAnalyzed: Int64?
        public var tagValuesAnalyzed: Int64?

        public init(status: Datadog.TimeseriesAnomalyInvestigationTagAnalysis.Status, analyzedTagKeys: [String]? = nil, tagKeysAnalyzed: Int64? = nil, tagValuesAnalyzed: Int64? = nil) {
            self.status = status
            self.analyzedTagKeys = analyzedTagKeys
            self.tagKeysAnalyzed = tagKeysAnalyzed
            self.tagValuesAnalyzed = tagValuesAnalyzed
        }
    }
}

extension Datadog.TimeseriesAnomalyInvestigationTagAnalysis.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "complete": .complete
            case "unsupported": .unsupported
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .complete: "complete"
        case .unsupported: "unsupported"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Datadog.TimeseriesAnomalyInvestigationTagAnalysis {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case complete
        case unsupported
        case failed
        case other(String)
    }
}
