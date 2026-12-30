public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SeverityOverrideRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SeverityOverrideRequestDataAttributes
        public var relationships: Datadog.SeverityOverrideRequestDataRelationships
        public let type: Datadog.SeverityOverrideRequestData.TypeValue
        public var id: String?

        public init(attributes: Datadog.SeverityOverrideRequestDataAttributes, relationships: Datadog.SeverityOverrideRequestDataRelationships, id: String? = nil) {
            self.attributes = attributes
            self.relationships = relationships
            self.id = id
            self.type = .severityOverride
        }

        private init(
            attributes: Datadog.SeverityOverrideRequestDataAttributes,
            relationships: Datadog.SeverityOverrideRequestDataRelationships,
            type: Datadog.SeverityOverrideRequestData.TypeValue,
            id: String?
        ) {
            self.attributes = attributes
            self.relationships = relationships
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.SeverityOverrideRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SeverityOverrideRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case severityOverride = "severity_override"
    }
}
