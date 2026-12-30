public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceDefinitionV1Contact: Hashable, Sendable, JSON.Coded {
        public var email: String?
        public var slack: String?

        public init(email: String? = nil, slack: String? = nil) {
            self.email = email
            self.slack = slack
        }
    }
}
