public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotionAPIKeyUpdate: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.NotionAPIKeyUpdate.TypeValue
        public var apiToken: Datadog.NotionAPIKeyUpdateApiToken?

        public init(apiToken: Datadog.NotionAPIKeyUpdateApiToken? = nil) {
            self.apiToken = apiToken
            self.type = .notionApiKey
        }

        private init(type: Datadog.NotionAPIKeyUpdate.TypeValue, apiToken: Datadog.NotionAPIKeyUpdateApiToken?) {
            self.type = type
            self.apiToken = apiToken
        }
    }
}

extension Datadog.NotionAPIKeyUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.NotionAPIKeyUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case notionApiKey = "NotionAPIKey"
    }
}
