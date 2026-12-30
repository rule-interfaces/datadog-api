public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntityRiskScoreContribution: Hashable, Sendable, JSON.Coded {
        public var scoreImpact: Double
        public var type: Datadog.EntityRiskScoreContribution.TypeValue
        public var value: Double?

        public init(scoreImpact: Double, type: Datadog.EntityRiskScoreContribution.TypeValue, value: Double? = nil) {
            self.scoreImpact = scoreImpact
            self.type = type
            self.value = value
        }
    }
}

extension Datadog.EntityRiskScoreContribution.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "points": .points
            case "multiplier": .multiplier
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .points: "points"
        case .multiplier: "multiplier"
        case .other(let value): value
        }
    }
}

extension Datadog.EntityRiskScoreContribution {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case points
        case multiplier
        case other(String)
    }
}
