public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityEntityRiskScore: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityEntityRiskScoreAttributes
        public var id: String
        public let type: Datadog.SecurityEntityRiskScore.TypeValue

        public init(attributes: Datadog.SecurityEntityRiskScoreAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .securityEntityRiskScore
        }

        private init(attributes: Datadog.SecurityEntityRiskScoreAttributes, id: String, type: Datadog.SecurityEntityRiskScore.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.SecurityEntityRiskScore.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityEntityRiskScore {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case securityEntityRiskScore = "SecurityEntityRiskScore"
    }
}
