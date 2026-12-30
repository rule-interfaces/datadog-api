public import Datadog_Types_1
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.User?
        public var included: [Datadog.UserResponseIncludedItem]?

        public init(data: Datadog.User? = nil, included: [Datadog.UserResponseIncludedItem]? = nil) {
            self.data = data
            self.included = included
        }
    }
}
