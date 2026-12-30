public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SplitAPIKeyUpdate: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.SplitAPIKeyUpdate.TypeValue
        public var apiKey: Datadog.SplitAPIKeyUpdateApiKey?

        public init(apiKey: Datadog.SplitAPIKeyUpdateApiKey? = nil) {
            self.apiKey = apiKey
            self.type = .splitApiKey
        }

        private init(type: Datadog.SplitAPIKeyUpdate.TypeValue, apiKey: Datadog.SplitAPIKeyUpdateApiKey?) {
            self.type = type
            self.apiKey = apiKey
        }
    }
}

extension Datadog.SplitAPIKeyUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SplitAPIKeyUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case splitApiKey = "SplitAPIKey"
    }
}
