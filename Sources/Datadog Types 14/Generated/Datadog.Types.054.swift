public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceAccountAccessTokenCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ServiceAccountAccessTokenCreateAttributes
        public let type: Datadog.ServiceAccountAccessTokenCreateData.TypeValue

        public init(attributes: Datadog.ServiceAccountAccessTokenCreateAttributes) {
            self.attributes = attributes
            self.type = .serviceAccessTokens
        }

        private init(attributes: Datadog.ServiceAccountAccessTokenCreateAttributes, type: Datadog.ServiceAccountAccessTokenCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.ServiceAccountAccessTokenCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ServiceAccountAccessTokenCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case serviceAccessTokens = "service_access_tokens"
    }
}
