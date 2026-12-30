public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FastlyAPIKeyUpdate: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.FastlyAPIKeyUpdate.TypeValue
        public var apiKey: Datadog.FastlyAPIKeyUpdateApiKey?

        public init(apiKey: Datadog.FastlyAPIKeyUpdateApiKey? = nil) {
            self.apiKey = apiKey
            self.type = .fastlyApiKey
        }

        private init(type: Datadog.FastlyAPIKeyUpdate.TypeValue, apiKey: Datadog.FastlyAPIKeyUpdateApiKey?) {
            self.type = type
            self.apiKey = apiKey
        }
    }
}

extension Datadog.FastlyAPIKeyUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.FastlyAPIKeyUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fastlyApiKey = "FastlyAPIKey"
    }
}
