public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnonymizeUserError: Hashable, Sendable, JSON.Coded {
        public var error: String
        public var userId: String

        public init(error: String, userId: String) {
            self.error = error
            self.userId = userId
        }
    }
}
