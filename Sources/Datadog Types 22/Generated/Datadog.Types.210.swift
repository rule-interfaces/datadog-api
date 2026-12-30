public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamHierarchyMember: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.TeamHierarchyMemberAttributes
        public var id: String
        public var relationships: Datadog.TeamHierarchyMemberRelationships
        public let type: Datadog.TeamHierarchyMember.TypeValue

        public init(attributes: Datadog.TeamHierarchyMemberAttributes, id: String, relationships: Datadog.TeamHierarchyMemberRelationships) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .userTeamRelationship
        }

        private init(attributes: Datadog.TeamHierarchyMemberAttributes, id: String, relationships: Datadog.TeamHierarchyMemberRelationships, type: Datadog.TeamHierarchyMember.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = type
        }
    }
}

extension Datadog.TeamHierarchyMember.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TeamHierarchyMember {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case userTeamRelationship = "user_team_relationship"
    }
}
