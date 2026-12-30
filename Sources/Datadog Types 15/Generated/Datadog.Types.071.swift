public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1UserResponse: Hashable, Sendable, JSON.Coded {
        public var user: Datadog.V1User?

        public init(user: Datadog.V1User? = nil) {
            self.user = user
        }
    }
}
