public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FastlyIntegration: Hashable, Sendable, JSON.Coded {
        public var credentials: Datadog.FastlyAPIKey
        public let type: Datadog.FastlyIntegration.TypeValue

        public init(credentials: Datadog.FastlyAPIKey) {
            self.credentials = credentials
            self.type = .fastly
        }

        private init(credentials: Datadog.FastlyAPIKey, type: Datadog.FastlyIntegration.TypeValue) {
            self.credentials = credentials
            self.type = type
        }
    }
}

extension Datadog.FastlyIntegration.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.FastlyIntegration {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fastly = "Fastly"
    }
}
