public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WidgetRelationshipItem: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.WidgetRelationshipData?

        public init(data: Datadog.WidgetRelationshipData? = nil) {
            self.data = data
        }
    }
}
