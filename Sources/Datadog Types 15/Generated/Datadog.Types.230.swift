public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamHierarchyMemberUserRelationship: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.TeamHierarchyMemberUserData

        public init(data: Datadog.TeamHierarchyMemberUserData) {
            self.data = data
        }
    }
}
