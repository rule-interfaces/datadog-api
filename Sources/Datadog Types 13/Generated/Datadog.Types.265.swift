public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PowerpackInnerWidgets: Hashable, Sendable, JSON.Coded {
        public var definition: JSON
        public var layout: Datadog.PowerpackInnerWidgetLayout?

        public init(definition: JSON, layout: Datadog.PowerpackInnerWidgetLayout? = nil) {
            self.definition = definition
            self.layout = layout
        }
    }
}
