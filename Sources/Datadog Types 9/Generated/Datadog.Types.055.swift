public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhooksIntegrationCustomVariableResponse: Hashable, Sendable, JSON.Coded {
        public var isSecret: Bool
        public var name: String
        public var value: String?

        public init(isSecret: Bool, name: String, value: String? = nil) {
            self.isSecret = isSecret
            self.name = name
            self.value = value
        }
    }
}
