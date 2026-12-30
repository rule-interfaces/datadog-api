public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnonymizeUsersRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var userIds: [String]

        public init(userIds: [String]) {
            self.userIds = userIds
        }
    }
}
