public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DegradationUpdateData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.DegradationUpdateData.TypeValue
        public var attributes: Datadog.DegradationUpdateDataAttributes?
        public var id: String?
        public var relationships: Datadog.DegradationUpdateDataRelationships?

        public init(attributes: Datadog.DegradationUpdateDataAttributes? = nil, id: String? = nil, relationships: Datadog.DegradationUpdateDataRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .degradationUpdates
        }

        private init(type: Datadog.DegradationUpdateData.TypeValue, attributes: Datadog.DegradationUpdateDataAttributes?, id: String?, relationships: Datadog.DegradationUpdateDataRelationships?) {
            self.type = type
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
        }
    }
}

extension Datadog.DegradationUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DegradationUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case degradationUpdates = "degradation_updates"
    }
}
