public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateOrUpdateWidgetRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var definition: Datadog.WidgetDefinition
        public var tags: [String]?

        public init(definition: Datadog.WidgetDefinition, tags: [String]? = nil) {
            self.definition = definition
            self.tags = tags
        }
    }
}
