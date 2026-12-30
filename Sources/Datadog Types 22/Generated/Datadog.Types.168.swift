public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SAMLConfiguration: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.SAMLConfiguration.TypeValue
        public var attributes: Datadog.SAMLConfigurationAttributes?
        public var relationships: Datadog.SAMLConfigurationRelationships?

        public init(id: String, attributes: Datadog.SAMLConfigurationAttributes? = nil, relationships: Datadog.SAMLConfigurationRelationships? = nil) {
            self.id = id
            self.attributes = attributes
            self.relationships = relationships
            self.type = .samlConfigurations
        }

        private init(id: String, type: Datadog.SAMLConfiguration.TypeValue, attributes: Datadog.SAMLConfigurationAttributes?, relationships: Datadog.SAMLConfigurationRelationships?) {
            self.id = id
            self.type = type
            self.attributes = attributes
            self.relationships = relationships
        }
    }
}

extension Datadog.SAMLConfiguration.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SAMLConfiguration {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case samlConfigurations = "saml_configurations"
    }
}
