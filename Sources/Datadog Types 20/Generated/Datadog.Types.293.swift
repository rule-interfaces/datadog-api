public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClickupIntegrationUpdate: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.ClickupIntegrationUpdate.TypeValue
        public var credentials: Datadog.ClickupAPIKeyUpdate?

        public init(credentials: Datadog.ClickupAPIKeyUpdate? = nil) {
            self.credentials = credentials
            self.type = .clickup
        }

        private init(type: Datadog.ClickupIntegrationUpdate.TypeValue, credentials: Datadog.ClickupAPIKeyUpdate?) {
            self.type = type
            self.credentials = credentials
        }
    }
}

extension Datadog.ClickupIntegrationUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ClickupIntegrationUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case clickup = "Clickup"
    }
}
