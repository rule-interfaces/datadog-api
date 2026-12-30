public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FastlyAccountUpdateRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var apiKey: String?
        public var name: String?

        public init(apiKey: String? = nil, name: String? = nil) {
            self.apiKey = apiKey
            self.name = name
        }
    }
}
