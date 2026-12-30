public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntityRiskContributorTypeStats: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var elementType: Datadog.EntityRiskContributorTypeStats.ElementType
        public var riskScore: Double
        public var ruleCount: Int64?

        public init(count: Int64, elementType: Datadog.EntityRiskContributorTypeStats.ElementType, riskScore: Double, ruleCount: Int64? = nil) {
            self.count = count
            self.elementType = elementType
            self.riskScore = riskScore
            self.ruleCount = ruleCount
        }
    }
}

extension Datadog.EntityRiskContributorTypeStats.ElementType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "signals": .signals
            case "misconfigurations": .misconfigurations
            case "identity_risks": .identityRisks
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .signals: "signals"
        case .misconfigurations: "misconfigurations"
        case .identityRisks: "identity_risks"
        case .other(let value): value
        }
    }
}

extension Datadog.EntityRiskContributorTypeStats {
    public enum ElementType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case signals
        case misconfigurations
        case identityRisks
        case other(String)
    }
}
