public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotionAPIKey: Hashable, Sendable, JSON.Coded {
        public var apiToken: Datadog.NotionAPIKeyApiToken
        public let type: Datadog.NotionAPIKey.TypeValue

        public init(apiToken: Datadog.NotionAPIKeyApiToken) {
            self.apiToken = apiToken
            self.type = .notionApiKey
        }

        private init(apiToken: Datadog.NotionAPIKeyApiToken, type: Datadog.NotionAPIKey.TypeValue) {
            self.apiToken = apiToken
            self.type = type
        }
    }
}

extension Datadog.NotionAPIKey.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.NotionAPIKey {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case notionApiKey = "NotionAPIKey"
    }
}
