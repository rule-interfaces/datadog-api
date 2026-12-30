public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusPageDataRelationshipsLastModifiedByUser: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.StatusPageDataRelationshipsLastModifiedByUserData

        public init(data: Datadog.StatusPageDataRelationshipsLastModifiedByUserData) {
            self.data = data
        }
    }
}
