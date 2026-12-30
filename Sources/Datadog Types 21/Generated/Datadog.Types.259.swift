public import Datadog_Types_1
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OktaIntegrationUpdate: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.OktaIntegrationUpdate.TypeValue
        public var credentials: Datadog.OktaAPITokenUpdate?

        public init(credentials: Datadog.OktaAPITokenUpdate? = nil) {
            self.credentials = credentials
            self.type = .okta
        }

        private init(type: Datadog.OktaIntegrationUpdate.TypeValue, credentials: Datadog.OktaAPITokenUpdate?) {
            self.type = type
            self.credentials = credentials
        }
    }
}

extension Datadog.OktaIntegrationUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OktaIntegrationUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case okta = "Okta"
    }
}
