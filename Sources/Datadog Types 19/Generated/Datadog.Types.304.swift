public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimeseriesAnomalyInvestigationInfluentialTagFinding: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var headline: String
        public var tag: Datadog.TimeseriesAnomalyInvestigationFindingTag
        public let type: Datadog.TimeseriesAnomalyInvestigationInfluentialTagFinding.TypeValue

        public init(description: String, headline: String, tag: Datadog.TimeseriesAnomalyInvestigationFindingTag) {
            self.description = description
            self.headline = headline
            self.tag = tag
            self.type = .influentialTag
        }

        private init(description: String, headline: String, tag: Datadog.TimeseriesAnomalyInvestigationFindingTag, type: Datadog.TimeseriesAnomalyInvestigationInfluentialTagFinding.TypeValue) {
            self.description = description
            self.headline = headline
            self.tag = tag
            self.type = type
        }
    }
}

extension Datadog.TimeseriesAnomalyInvestigationInfluentialTagFinding.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TimeseriesAnomalyInvestigationInfluentialTagFinding {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case influentialTag = "influential_tag"
    }
}
