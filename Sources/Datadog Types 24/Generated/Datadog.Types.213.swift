public import Datadog_Types_1
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntityRiskContributorsData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.EntityRiskContributorsAttributes
        public var id: String
        public let type: Datadog.EntityRiskContributorsData.TypeValue

        public init(attributes: Datadog.EntityRiskContributorsAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .entityRiskContributors
        }

        private init(attributes: Datadog.EntityRiskContributorsAttributes, id: String, type: Datadog.EntityRiskContributorsData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.EntityRiskContributorsData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.EntityRiskContributorsData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case entityRiskContributors = "entity_risk_contributors"
    }
}
