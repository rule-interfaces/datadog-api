public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamHierarchyLinkTeam: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.TeamHierarchyLinkTeam.TypeValue
        public var attributes: Datadog.TeamHierarchyLinkTeamAttributes?

        public init(id: String, attributes: Datadog.TeamHierarchyLinkTeamAttributes? = nil) {
            self.id = id
            self.attributes = attributes
            self.type = .team
        }

        private init(id: String, type: Datadog.TeamHierarchyLinkTeam.TypeValue, attributes: Datadog.TeamHierarchyLinkTeamAttributes?) {
            self.id = id
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.TeamHierarchyLinkTeam.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TeamHierarchyLinkTeam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case team
    }
}
