public import Datadog_Types_1
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OktaIntegration: Hashable, Sendable, JSON.Coded {
        public var credentials: Datadog.OktaAPIToken
        public let type: Datadog.OktaIntegration.TypeValue

        public init(credentials: Datadog.OktaAPIToken) {
            self.credentials = credentials
            self.type = .okta
        }

        private init(credentials: Datadog.OktaAPIToken, type: Datadog.OktaIntegration.TypeValue) {
            self.credentials = credentials
            self.type = type
        }
    }
}

extension Datadog.OktaIntegration.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OktaIntegration {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case okta = "Okta"
    }
}
