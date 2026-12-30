public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamHierarchyLinkCreate: Hashable, Sendable, JSON.Coded {
        public var relationships: Datadog.TeamHierarchyLinkCreateRelationships
        public let type: Datadog.TeamHierarchyLinkCreate.TypeValue

        public init(relationships: Datadog.TeamHierarchyLinkCreateRelationships) {
            self.relationships = relationships
            self.type = .teamHierarchyLinks
        }

        private init(relationships: Datadog.TeamHierarchyLinkCreateRelationships, type: Datadog.TeamHierarchyLinkCreate.TypeValue) {
            self.relationships = relationships
            self.type = type
        }
    }
}

extension Datadog.TeamHierarchyLinkCreate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TeamHierarchyLinkCreate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamHierarchyLinks = "team_hierarchy_links"
    }
}
