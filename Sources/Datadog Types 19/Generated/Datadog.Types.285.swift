public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VirusTotalAPIKey: Hashable, Sendable, JSON.Coded {
        public var apiKey: Datadog.VirusTotalAPIKeyApiKey
        public let type: Datadog.VirusTotalAPIKey.TypeValue

        public init(apiKey: Datadog.VirusTotalAPIKeyApiKey) {
            self.apiKey = apiKey
            self.type = .virusTotalApiKey
        }

        private init(apiKey: Datadog.VirusTotalAPIKeyApiKey, type: Datadog.VirusTotalAPIKey.TypeValue) {
            self.apiKey = apiKey
            self.type = type
        }
    }
}

extension Datadog.VirusTotalAPIKey.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.VirusTotalAPIKey {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case virusTotalApiKey = "VirusTotalAPIKey"
    }
}
