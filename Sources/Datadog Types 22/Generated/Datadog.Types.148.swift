public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShiftData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.ShiftData.TypeValue
        public var attributes: Datadog.ShiftDataAttributes?
        public var id: String?
        public var relationships: Datadog.ShiftDataRelationships?

        public init(attributes: Datadog.ShiftDataAttributes? = nil, id: String? = nil, relationships: Datadog.ShiftDataRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .shifts
        }

        private init(type: Datadog.ShiftData.TypeValue, attributes: Datadog.ShiftDataAttributes?, id: String?, relationships: Datadog.ShiftDataRelationships?) {
            self.type = type
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
        }
    }
}

extension Datadog.ShiftData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ShiftData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case shifts
    }
}
