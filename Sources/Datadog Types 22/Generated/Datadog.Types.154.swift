public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamOnCallRespondersData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.TeamOnCallRespondersData.TypeValue
        public var id: String?
        public var relationships: Datadog.TeamOnCallRespondersDataRelationships?

        public init(id: String? = nil, relationships: Datadog.TeamOnCallRespondersDataRelationships? = nil) {
            self.id = id
            self.relationships = relationships
            self.type = .teamOncallResponders
        }

        private init(type: Datadog.TeamOnCallRespondersData.TypeValue, id: String?, relationships: Datadog.TeamOnCallRespondersDataRelationships?) {
            self.type = type
            self.id = id
            self.relationships = relationships
        }
    }
}

extension Datadog.TeamOnCallRespondersData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TeamOnCallRespondersData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamOncallResponders = "team_oncall_responders"
    }
}
