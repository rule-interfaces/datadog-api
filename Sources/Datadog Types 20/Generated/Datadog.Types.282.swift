public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AsanaIntegration: Hashable, Sendable, JSON.Coded {
        public var credentials: Datadog.AsanaAccessToken
        public let type: Datadog.AsanaIntegration.TypeValue

        public init(credentials: Datadog.AsanaAccessToken) {
            self.credentials = credentials
            self.type = .asana
        }

        private init(credentials: Datadog.AsanaAccessToken, type: Datadog.AsanaIntegration.TypeValue) {
            self.credentials = credentials
            self.type = type
        }
    }
}

extension Datadog.AsanaIntegration.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AsanaIntegration {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case asana = "Asana"
    }
}
