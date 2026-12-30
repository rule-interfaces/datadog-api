public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimeseriesAnomalyInvestigationFindingTag: Hashable, Sendable, JSON.Coded {
        public var influenceType: Datadog.TimeseriesAnomalyInvestigationFindingTag.InfluenceType
        public var key: String
        public var rating: Double
        public var synonyms: [Datadog.TimeseriesAnomalyInvestigationFindingSynonym]
        public var values: [String]

        public init(
            influenceType: Datadog.TimeseriesAnomalyInvestigationFindingTag.InfluenceType,
            key: String,
            rating: Double,
            synonyms: [Datadog.TimeseriesAnomalyInvestigationFindingSynonym],
            values: [String]
        ) {
            self.influenceType = influenceType
            self.key = key
            self.rating = rating
            self.synonyms = synonyms
            self.values = values
        }
    }
}

extension Datadog.TimeseriesAnomalyInvestigationFindingTag.InfluenceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "shape": .shape
            case "value": .value
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .shape: "shape"
        case .value: "value"
        case .other(let value): value
        }
    }
}

extension Datadog.TimeseriesAnomalyInvestigationFindingTag {
    public enum InfluenceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case shape
        case value
        case other(String)
    }
}
