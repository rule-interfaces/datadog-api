public import Datadog_Types_1
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotionIntegrationUpdate: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.NotionIntegrationUpdate.TypeValue
        public var credentials: Datadog.NotionAPIKeyUpdate?

        public init(credentials: Datadog.NotionAPIKeyUpdate? = nil) {
            self.credentials = credentials
            self.type = .notion
        }

        private init(type: Datadog.NotionIntegrationUpdate.TypeValue, credentials: Datadog.NotionAPIKeyUpdate?) {
            self.type = type
            self.credentials = credentials
        }
    }
}

extension Datadog.NotionIntegrationUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.NotionIntegrationUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case notion = "Notion"
    }
}
