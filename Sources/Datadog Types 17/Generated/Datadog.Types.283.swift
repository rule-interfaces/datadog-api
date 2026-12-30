public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GreyNoiseAPIKey: Hashable, Sendable, JSON.Coded {
        public var apiKey: Datadog.GreyNoiseAPIKeyApiKey
        public let type: Datadog.GreyNoiseAPIKey.TypeValue

        public init(apiKey: Datadog.GreyNoiseAPIKeyApiKey) {
            self.apiKey = apiKey
            self.type = .greyNoiseApiKey
        }

        private init(apiKey: Datadog.GreyNoiseAPIKeyApiKey, type: Datadog.GreyNoiseAPIKey.TypeValue) {
            self.apiKey = apiKey
            self.type = type
        }
    }
}

extension Datadog.GreyNoiseAPIKey.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GreyNoiseAPIKey {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case greyNoiseApiKey = "GreyNoiseAPIKey"
    }
}
