public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CircleCIIntegrationUpdate: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.CircleCIIntegrationUpdate.TypeValue
        public var credentials: Datadog.CircleCIAPIKeyUpdate?

        public init(credentials: Datadog.CircleCIAPIKeyUpdate? = nil) {
            self.credentials = credentials
            self.type = .circleCi
        }

        private init(type: Datadog.CircleCIIntegrationUpdate.TypeValue, credentials: Datadog.CircleCIAPIKeyUpdate?) {
            self.type = type
            self.credentials = credentials
        }
    }
}

extension Datadog.CircleCIIntegrationUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CircleCIIntegrationUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case circleCi = "CircleCI"
    }
}
