public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FastlyIntegrationUpdate: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.FastlyIntegrationUpdate.TypeValue
        public var credentials: Datadog.FastlyAPIKeyUpdate?

        public init(credentials: Datadog.FastlyAPIKeyUpdate? = nil) {
            self.credentials = credentials
            self.type = .fastly
        }

        private init(type: Datadog.FastlyIntegrationUpdate.TypeValue, credentials: Datadog.FastlyAPIKeyUpdate?) {
            self.type = type
            self.credentials = credentials
        }
    }
}

extension Datadog.FastlyIntegrationUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.FastlyIntegrationUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fastly = "Fastly"
    }
}
