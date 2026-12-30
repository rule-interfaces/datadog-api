public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LaunchDarklyIntegration: Hashable, Sendable, JSON.Coded {
        public var credentials: Datadog.LaunchDarklyAPIKey
        public let type: Datadog.LaunchDarklyIntegration.TypeValue

        public init(credentials: Datadog.LaunchDarklyAPIKey) {
            self.credentials = credentials
            self.type = .launchDarkly
        }

        private init(credentials: Datadog.LaunchDarklyAPIKey, type: Datadog.LaunchDarklyIntegration.TypeValue) {
            self.credentials = credentials
            self.type = type
        }
    }
}

extension Datadog.LaunchDarklyIntegration.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LaunchDarklyIntegration {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case launchDarkly = "LaunchDarkly"
    }
}
