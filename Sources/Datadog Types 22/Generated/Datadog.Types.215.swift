public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WidgetData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.WidgetAttributes
        public var id: String
        public var type: String
        public var relationships: Datadog.WidgetRelationships?

        public init(attributes: Datadog.WidgetAttributes, id: String, type: String, relationships: Datadog.WidgetRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = type
            self.relationships = relationships
        }
    }
}
