public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusPagesComponentDataRelationshipsCreatedByUser: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.StatusPagesComponentDataRelationshipsCreatedByUserData

        public init(data: Datadog.StatusPagesComponentDataRelationshipsCreatedByUserData) {
            self.data = data
        }
    }
}
