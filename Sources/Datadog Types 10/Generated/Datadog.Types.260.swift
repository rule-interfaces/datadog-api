public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DegradationUpdateDataRelationshipsUser: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.DegradationUpdateDataRelationshipsUserData

        public init(data: Datadog.DegradationUpdateDataRelationshipsUserData) {
            self.data = data
        }
    }
}
