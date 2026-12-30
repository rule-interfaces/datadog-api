public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatuspageAccountCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var apiKey: String

        public init(apiKey: String) {
            self.apiKey = apiKey
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatuspageAccountUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var apiKey: String?

        public init(apiKey: String? = nil) {
            self.apiKey = apiKey
        }
    }
}
