public import Datadog_Types_1
public import Datadog_Types_16
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateOverrideRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CreateOverrideRequestAttributes
        public let type: Datadog.CreateOverrideRequestData.TypeValue
        public var relationships: Datadog.CreateOverrideRequestRelationships?

        public init(attributes: Datadog.CreateOverrideRequestAttributes, relationships: Datadog.CreateOverrideRequestRelationships? = nil) {
            self.attributes = attributes
            self.relationships = relationships
            self.type = .overrides
        }

        private init(attributes: Datadog.CreateOverrideRequestAttributes, type: Datadog.CreateOverrideRequestData.TypeValue, relationships: Datadog.CreateOverrideRequestRelationships?) {
            self.attributes = attributes
            self.type = type
            self.relationships = relationships
        }
    }
}

extension Datadog.CreateOverrideRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CreateOverrideRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case overrides
    }
}
