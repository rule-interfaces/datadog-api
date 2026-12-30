public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamHierarchyLinksResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.TeamHierarchyLink]?
        public var included: [Datadog.TeamHierarchyLinkTeam]?
        public var links: Datadog.TeamsHierarchyLinksResponseLinks?
        public var meta: Datadog.TeamsHierarchyLinksResponseMeta?

        public init(
            data: [Datadog.TeamHierarchyLink]? = nil,
            included: [Datadog.TeamHierarchyLinkTeam]? = nil,
            links: Datadog.TeamsHierarchyLinksResponseLinks? = nil,
            meta: Datadog.TeamsHierarchyLinksResponseMeta? = nil
        ) {
            self.data = data
            self.included = included
            self.links = links
            self.meta = meta
        }
    }
}
