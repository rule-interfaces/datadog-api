public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateWorkflowResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.WorkflowDataUpdate?

        public init(data: Datadog.WorkflowDataUpdate? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Widget: Hashable, Sendable, JSON.Coded {
        public var definition: Datadog.V1WidgetDefinition
        public var id: Int64?
        public var layout: Datadog.WidgetLayout?

        public init(definition: Datadog.V1WidgetDefinition, id: Int64? = nil, layout: Datadog.WidgetLayout? = nil) {
            self.definition = definition
            self.id = id
            self.layout = layout
        }
    }
}
