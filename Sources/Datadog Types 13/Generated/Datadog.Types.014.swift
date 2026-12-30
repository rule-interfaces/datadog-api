public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgSAMLPreferencesData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.OrgSAMLPreferencesAttributes
        public let type: Datadog.OrgSAMLPreferencesData.TypeValue
        public var id: String?

        public init(attributes: Datadog.OrgSAMLPreferencesAttributes, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .samlPreferences
        }

        private init(attributes: Datadog.OrgSAMLPreferencesAttributes, type: Datadog.OrgSAMLPreferencesData.TypeValue, id: String?) {
            self.attributes = attributes
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.OrgSAMLPreferencesData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OrgSAMLPreferencesData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case samlPreferences = "saml_preferences"
    }
}
