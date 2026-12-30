public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScorecardScoreAttributes: Hashable, Sendable, JSON.Coded {
        public var aggregation: Datadog.ScorecardScoreAttributes.Aggregation?
        public var denominator: Int64?
        public var level: Int64?
        public var numerator: Int64?
        public var score: Double?
        public var totalEntities: Int64?
        public var totalFail: Int64?
        public var totalNoData: Int64?
        public var totalPass: Int64?
        public var totalSkip: Int64?

        public init(
            aggregation: Datadog.ScorecardScoreAttributes.Aggregation? = nil,
            denominator: Int64? = nil,
            level: Int64? = nil,
            numerator: Int64? = nil,
            score: Double? = nil,
            totalEntities: Int64? = nil,
            totalFail: Int64? = nil,
            totalNoData: Int64? = nil,
            totalPass: Int64? = nil,
            totalSkip: Int64? = nil
        ) {
            self.aggregation = aggregation
            self.denominator = denominator
            self.level = level
            self.numerator = numerator
            self.score = score
            self.totalEntities = totalEntities
            self.totalFail = totalFail
            self.totalNoData = totalNoData
            self.totalPass = totalPass
            self.totalSkip = totalSkip
        }
    }
}

extension Datadog.ScorecardScoreAttributes.Aggregation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "by-entity": .byEntity
            case "by-rule": .byRule
            case "by-scorecard": .byScorecard
            case "by-team": .byTeam
            case "by-kind": .byKind
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .byEntity: "by-entity"
        case .byRule: "by-rule"
        case .byScorecard: "by-scorecard"
        case .byTeam: "by-team"
        case .byKind: "by-kind"
        case .other(let value): value
        }
    }
}

extension Datadog.ScorecardScoreAttributes {
    public enum Aggregation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case byEntity
        case byRule
        case byScorecard
        case byTeam
        case byKind
        case other(String)
    }
}
