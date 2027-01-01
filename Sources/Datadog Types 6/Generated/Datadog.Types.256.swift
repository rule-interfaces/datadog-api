public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelationshipToUserTeamTeamData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.RelationshipToUserTeamTeamData.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .team
        }

        private init(id: String, type: Datadog.RelationshipToUserTeamTeamData.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.RelationshipToUserTeamTeamData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RelationshipToUserTeamTeamData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case team
    }
}
