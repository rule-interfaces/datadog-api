public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AsanaIntegrationUpdate: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.AsanaIntegrationUpdate.TypeValue
        public var credentials: Datadog.AsanaAccessTokenUpdate?

        public init(credentials: Datadog.AsanaAccessTokenUpdate? = nil) {
            self.credentials = credentials
            self.type = .asana
        }

        private init(type: Datadog.AsanaIntegrationUpdate.TypeValue, credentials: Datadog.AsanaAccessTokenUpdate?) {
            self.type = type
            self.credentials = credentials
        }
    }
}

extension Datadog.AsanaIntegrationUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AsanaIntegrationUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case asana = "Asana"
    }
}
