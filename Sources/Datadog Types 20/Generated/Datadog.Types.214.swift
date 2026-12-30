public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FindingCaseResponseData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.FindingCaseResponseData.TypeValue
        public var attributes: Datadog.FindingCaseResponseDataAttributes?
        public var id: String?
        public var relationships: Datadog.FindingCaseResponseDataRelationships?

        @inline(never)
        public init(attributes: Datadog.FindingCaseResponseDataAttributes? = nil, id: String? = nil, relationships: Datadog.FindingCaseResponseDataRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .cases
        }

        private init(
            type: Datadog.FindingCaseResponseData.TypeValue,
            attributes: Datadog.FindingCaseResponseDataAttributes?,
            id: String?,
            relationships: Datadog.FindingCaseResponseDataRelationships?
        ) {
            self.type = type
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
        }
    }
}

extension Datadog.FindingCaseResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.FindingCaseResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cases
    }
}
