public import Datadog_Types_1
public import Datadog_Types_18
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PowerpackData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.PowerpackAttributes?
        public var id: String?
        public var relationships: Datadog.PowerpackRelationships?
        public var type: String?

        public init(attributes: Datadog.PowerpackAttributes? = nil, id: String? = nil, relationships: Datadog.PowerpackRelationships? = nil, type: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = type
        }
    }
}
