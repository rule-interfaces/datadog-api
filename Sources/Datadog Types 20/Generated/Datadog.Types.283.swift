public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CircleCIIntegration: Hashable, Sendable, JSON.Coded {
        public var credentials: Datadog.CircleCIAPIKey
        public let type: Datadog.CircleCIIntegration.TypeValue

        public init(credentials: Datadog.CircleCIAPIKey) {
            self.credentials = credentials
            self.type = .circleCi
        }

        private init(credentials: Datadog.CircleCIAPIKey, type: Datadog.CircleCIIntegration.TypeValue) {
            self.credentials = credentials
            self.type = type
        }
    }
}

extension Datadog.CircleCIIntegration.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CircleCIIntegration {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case circleCi = "CircleCI"
    }
}
