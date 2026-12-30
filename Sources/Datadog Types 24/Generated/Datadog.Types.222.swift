public import Datadog_Types_1
public import Datadog_Types_22
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamHierarchyLink: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.TeamHierarchyLinkAttributes
        public var id: String
        public let type: Datadog.TeamHierarchyLink.TypeValue
        public var relationships: Datadog.TeamHierarchyLinkRelationships?

        public init(attributes: Datadog.TeamHierarchyLinkAttributes, id: String, relationships: Datadog.TeamHierarchyLinkRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .teamHierarchyLinks
        }

        private init(attributes: Datadog.TeamHierarchyLinkAttributes, id: String, type: Datadog.TeamHierarchyLink.TypeValue, relationships: Datadog.TeamHierarchyLinkRelationships?) {
            self.attributes = attributes
            self.id = id
            self.type = type
            self.relationships = relationships
        }
    }
}

extension Datadog.TeamHierarchyLink.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TeamHierarchyLink {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamHierarchyLinks = "team_hierarchy_links"
    }
}
