public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LaunchDarklyIntegrationUpdate: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.LaunchDarklyIntegrationUpdate.TypeValue
        public var credentials: Datadog.LaunchDarklyAPIKeyUpdate?

        public init(credentials: Datadog.LaunchDarklyAPIKeyUpdate? = nil) {
            self.credentials = credentials
            self.type = .launchDarkly
        }

        private init(type: Datadog.LaunchDarklyIntegrationUpdate.TypeValue, credentials: Datadog.LaunchDarklyAPIKeyUpdate?) {
            self.type = type
            self.credentials = credentials
        }
    }
}

extension Datadog.LaunchDarklyIntegrationUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LaunchDarklyIntegrationUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case launchDarkly = "LaunchDarkly"
    }
}
