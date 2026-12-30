public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScorecardScoreData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.ScorecardScoreData.TypeValue
        public var attributes: Datadog.ScorecardScoreAttributes?
        public var relationships: Datadog.ScorecardScoreRelationships?

        public init(id: String, attributes: Datadog.ScorecardScoreAttributes? = nil, relationships: Datadog.ScorecardScoreRelationships? = nil) {
            self.id = id
            self.attributes = attributes
            self.relationships = relationships
            self.type = .score
        }

        private init(id: String, type: Datadog.ScorecardScoreData.TypeValue, attributes: Datadog.ScorecardScoreAttributes?, relationships: Datadog.ScorecardScoreRelationships?) {
            self.id = id
            self.type = type
            self.attributes = attributes
            self.relationships = relationships
        }
    }
}

extension Datadog.ScorecardScoreData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ScorecardScoreData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case score
    }
}
