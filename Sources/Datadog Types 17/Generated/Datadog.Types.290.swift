public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GreyNoiseAPIKeyUpdate: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.GreyNoiseAPIKeyUpdate.TypeValue
        public var apiKey: Datadog.GreyNoiseAPIKeyUpdateApiKey?

        public init(apiKey: Datadog.GreyNoiseAPIKeyUpdateApiKey? = nil) {
            self.apiKey = apiKey
            self.type = .greyNoiseApiKey
        }

        private init(type: Datadog.GreyNoiseAPIKeyUpdate.TypeValue, apiKey: Datadog.GreyNoiseAPIKeyUpdateApiKey?) {
            self.type = type
            self.apiKey = apiKey
        }
    }
}

extension Datadog.GreyNoiseAPIKeyUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GreyNoiseAPIKeyUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case greyNoiseApiKey = "GreyNoiseAPIKey"
    }
}
