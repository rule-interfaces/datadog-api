public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WidgetRelationships: Hashable, Sendable, JSON.Coded {
        public var createdBy: Datadog.WidgetRelationshipItem?
        public var modifiedBy: Datadog.WidgetRelationshipItem?

        public init(createdBy: Datadog.WidgetRelationshipItem? = nil, modifiedBy: Datadog.WidgetRelationshipItem? = nil) {
            self.createdBy = createdBy
            self.modifiedBy = modifiedBy
        }
    }
}
