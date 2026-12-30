public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SplitAPIKey: Hashable, Sendable, JSON.Coded {
        public var apiKey: Datadog.SplitAPIKeyApiKey
        public let type: Datadog.SplitAPIKey.TypeValue

        public init(apiKey: Datadog.SplitAPIKeyApiKey) {
            self.apiKey = apiKey
            self.type = .splitApiKey
        }

        private init(apiKey: Datadog.SplitAPIKeyApiKey, type: Datadog.SplitAPIKey.TypeValue) {
            self.apiKey = apiKey
            self.type = type
        }
    }
}

extension Datadog.SplitAPIKey.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SplitAPIKey {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case splitApiKey = "SplitAPIKey"
    }
}
