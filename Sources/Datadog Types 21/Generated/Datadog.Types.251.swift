public import Datadog_Types_1
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotionIntegration: Hashable, Sendable, JSON.Coded {
        public var credentials: Datadog.NotionAPIKey
        public let type: Datadog.NotionIntegration.TypeValue

        public init(credentials: Datadog.NotionAPIKey) {
            self.credentials = credentials
            self.type = .notion
        }

        private init(credentials: Datadog.NotionAPIKey, type: Datadog.NotionIntegration.TypeValue) {
            self.credentials = credentials
            self.type = type
        }
    }
}

extension Datadog.NotionIntegration.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.NotionIntegration {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case notion = "Notion"
    }
}
