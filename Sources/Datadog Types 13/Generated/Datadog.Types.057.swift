public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OAuth2WellKnownSitesData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.OAuth2WellKnownSitesAttributes
        public var id: String
        public let type: Datadog.OAuth2WellKnownSitesData.TypeValue

        public init(attributes: Datadog.OAuth2WellKnownSitesAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .env
        }

        private init(attributes: Datadog.OAuth2WellKnownSitesAttributes, id: String, type: Datadog.OAuth2WellKnownSitesData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.OAuth2WellKnownSitesData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OAuth2WellKnownSitesData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case env
    }
}
