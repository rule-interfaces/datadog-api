public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomDestinationElasticsearchDestinationAuth: Hashable, Sendable, JSON.Coded {
        public var password: String
        public var username: String

        public init(password: String, username: String) {
            self.password = password
            self.username = username
        }
    }
}
