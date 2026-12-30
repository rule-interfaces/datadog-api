public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct NullableRelationshipToUser: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.NullableRelationshipToUserData?

        public init(data: Datadog.NullableRelationshipToUserData? = nil) {
            self.data = data
        }
    }
}
