public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusPagesComponentGroupRelationshipsCreatedByUser: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.StatusPagesComponentGroupRelationshipsCreatedByUserData

        public init(data: Datadog.StatusPagesComponentGroupRelationshipsCreatedByUserData) {
            self.data = data
        }
    }
}
