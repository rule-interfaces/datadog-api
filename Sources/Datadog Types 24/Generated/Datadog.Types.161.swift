public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_22
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WidgetListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.WidgetData]
        public var included: [Datadog.WidgetIncludedUser]?
        public var meta: Datadog.WidgetSearchMeta?

        public init(data: [Datadog.WidgetData], included: [Datadog.WidgetIncludedUser]? = nil, meta: Datadog.WidgetSearchMeta? = nil) {
            self.data = data
            self.included = included
            self.meta = meta
        }
    }
}
