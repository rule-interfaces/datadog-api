public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamHierarchyMembersResponseMeta: Hashable, Sendable, JSON.Coded {
        public var page: Datadog.TeamHierarchyMembersPage

        public init(page: Datadog.TeamHierarchyMembersPage) {
            self.page = page
        }
    }
}
