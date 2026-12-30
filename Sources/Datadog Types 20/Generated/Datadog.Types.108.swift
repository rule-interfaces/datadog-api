public import Datadog_Types_1
public import Datadog_Types_16
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateCaseRequestData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.CreateCaseRequestData.TypeValue
        public var attributes: Datadog.CreateCaseRequestDataAttributes?
        public var relationships: Datadog.CreateCaseRequestDataRelationships?

        public init(attributes: Datadog.CreateCaseRequestDataAttributes? = nil, relationships: Datadog.CreateCaseRequestDataRelationships? = nil) {
            self.attributes = attributes
            self.relationships = relationships
            self.type = .cases
        }

        private init(type: Datadog.CreateCaseRequestData.TypeValue, attributes: Datadog.CreateCaseRequestDataAttributes?, relationships: Datadog.CreateCaseRequestDataRelationships?) {
            self.type = type
            self.attributes = attributes
            self.relationships = relationships
        }
    }
}

extension Datadog.CreateCaseRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CreateCaseRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cases
    }
}
