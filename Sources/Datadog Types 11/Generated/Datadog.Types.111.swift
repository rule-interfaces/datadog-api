public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FastlyAccountCreateRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var apiKey: String
        public var name: String
        public var services: [Datadog.FastlyService]?

        public init(apiKey: String, name: String, services: [Datadog.FastlyService]? = nil) {
            self.apiKey = apiKey
            self.name = name
            self.services = services
        }
    }
}
