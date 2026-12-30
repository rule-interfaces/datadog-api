public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_22
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamHierarchyMembersResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.TeamHierarchyMember]
        public var links: Datadog.TeamHierarchyMembersResponseLinks
        public var meta: Datadog.TeamHierarchyMembersResponseMeta
        public var included: [Datadog.TeamHierarchyMemberIncluded]?

        public init(
            data: [Datadog.TeamHierarchyMember],
            links: Datadog.TeamHierarchyMembersResponseLinks,
            meta: Datadog.TeamHierarchyMembersResponseMeta,
            included: [Datadog.TeamHierarchyMemberIncluded]? = nil
        ) {
            self.data = data
            self.links = links
            self.meta = meta
            self.included = included
        }
    }
}
