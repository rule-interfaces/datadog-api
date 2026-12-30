public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Vulnerability: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.VulnerabilityAttributes
        public var id: String
        public var relationships: Datadog.VulnerabilityRelationships
        public let type: Datadog.Vulnerability.TypeValue

        @inline(never)
        public init(attributes: Datadog.VulnerabilityAttributes, id: String, relationships: Datadog.VulnerabilityRelationships) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .vulnerabilities
        }

        private init(attributes: Datadog.VulnerabilityAttributes, id: String, relationships: Datadog.VulnerabilityRelationships, type: Datadog.Vulnerability.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = type
        }
    }
}

extension Datadog.Vulnerability.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.Vulnerability {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vulnerabilities
    }
}
