public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClickupIntegration: Hashable, Sendable, JSON.Coded {
        public var credentials: Datadog.ClickupAPIKey
        public let type: Datadog.ClickupIntegration.TypeValue

        public init(credentials: Datadog.ClickupAPIKey) {
            self.credentials = credentials
            self.type = .clickup
        }

        private init(credentials: Datadog.ClickupAPIKey, type: Datadog.ClickupIntegration.TypeValue) {
            self.credentials = credentials
            self.type = type
        }
    }
}

extension Datadog.ClickupIntegration.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ClickupIntegration {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case clickup = "Clickup"
    }
}
