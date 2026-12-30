public import Datadog_Types_1
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemediationGroupData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.RemediationGroupAttributes
        public var id: String
        public var relationships: Datadog.RemediationGroupRelationships
        public let type: Datadog.RemediationGroupData.TypeValue

        public init(attributes: Datadog.RemediationGroupAttributes, id: String, relationships: Datadog.RemediationGroupRelationships) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .remediationGroups
        }

        private init(attributes: Datadog.RemediationGroupAttributes, id: String, relationships: Datadog.RemediationGroupRelationships, type: Datadog.RemediationGroupData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = type
        }
    }
}

extension Datadog.RemediationGroupData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RemediationGroupData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case remediationGroups = "remediation_groups"
    }
}
