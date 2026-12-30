public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VirusTotalAPIKeyUpdate: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.VirusTotalAPIKeyUpdate.TypeValue
        public var apiKey: Datadog.VirusTotalAPIKeyUpdateApiKey?

        public init(apiKey: Datadog.VirusTotalAPIKeyUpdateApiKey? = nil) {
            self.apiKey = apiKey
            self.type = .virusTotalApiKey
        }

        private init(type: Datadog.VirusTotalAPIKeyUpdate.TypeValue, apiKey: Datadog.VirusTotalAPIKeyUpdateApiKey?) {
            self.type = type
            self.apiKey = apiKey
        }
    }
}

extension Datadog.VirusTotalAPIKeyUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.VirusTotalAPIKeyUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case virusTotalApiKey = "VirusTotalAPIKey"
    }
}
