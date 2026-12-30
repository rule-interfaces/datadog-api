public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelationshipToSAMLAssertionAttributeData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.RelationshipToSAMLAssertionAttributeData.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .samlAssertionAttributes
        }

        private init(id: String, type: Datadog.RelationshipToSAMLAssertionAttributeData.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.RelationshipToSAMLAssertionAttributeData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RelationshipToSAMLAssertionAttributeData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case samlAssertionAttributes = "saml_assertion_attributes"
    }
}
