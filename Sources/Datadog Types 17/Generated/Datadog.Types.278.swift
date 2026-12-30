public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FastlyAPIKey: Hashable, Sendable, JSON.Coded {
        public var apiKey: Datadog.FastlyAPIKeyApiKey
        public let type: Datadog.FastlyAPIKey.TypeValue

        public init(apiKey: Datadog.FastlyAPIKeyApiKey) {
            self.apiKey = apiKey
            self.type = .fastlyApiKey
        }

        private init(apiKey: Datadog.FastlyAPIKeyApiKey, type: Datadog.FastlyAPIKey.TypeValue) {
            self.apiKey = apiKey
            self.type = type
        }
    }
}

extension Datadog.FastlyAPIKey.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.FastlyAPIKey {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fastlyApiKey = "FastlyAPIKey"
    }
}
