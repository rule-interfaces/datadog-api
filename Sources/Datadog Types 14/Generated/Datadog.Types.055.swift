public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceAccountAccessTokenUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ServiceAccountAccessTokenUpdateAttributes
        public var id: String
        public let type: Datadog.ServiceAccountAccessTokenUpdateData.TypeValue

        public init(attributes: Datadog.ServiceAccountAccessTokenUpdateAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .serviceAccessTokens
        }

        private init(attributes: Datadog.ServiceAccountAccessTokenUpdateAttributes, id: String, type: Datadog.ServiceAccountAccessTokenUpdateData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.ServiceAccountAccessTokenUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ServiceAccountAccessTokenUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case serviceAccessTokens = "service_access_tokens"
    }
}
