public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_6
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunWorkflowWidgetDefinition: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.RunWorkflowWidgetDefinition.TypeValue
        public var workflowId: String
        public var customLinks: [Datadog.WidgetCustomLink]?
        public var description: String?
        public var inputs: [Datadog.RunWorkflowWidgetInput]?
        public var time: Datadog.WidgetTime?
        public var title: String?
        public var titleAlign: Datadog.RunWorkflowWidgetDefinition.TitleAlign?
        public var titleSize: String?

        public init(
            workflowId: String,
            customLinks: [Datadog.WidgetCustomLink]? = nil,
            description: String? = nil,
            inputs: [Datadog.RunWorkflowWidgetInput]? = nil,
            time: Datadog.WidgetTime? = nil,
            title: String? = nil,
            titleAlign: Datadog.RunWorkflowWidgetDefinition.TitleAlign? = nil,
            titleSize: String? = nil
        ) {
            self.workflowId = workflowId
            self.customLinks = customLinks
            self.description = description
            self.inputs = inputs
            self.time = time
            self.title = title
            self.titleAlign = titleAlign
            self.titleSize = titleSize
            self.type = .runWorkflow
        }

        private init(
            type: Datadog.RunWorkflowWidgetDefinition.TypeValue,
            workflowId: String,
            customLinks: [Datadog.WidgetCustomLink]?,
            description: String?,
            inputs: [Datadog.RunWorkflowWidgetInput]?,
            time: Datadog.WidgetTime?,
            title: String?,
            titleAlign: Datadog.RunWorkflowWidgetDefinition.TitleAlign?,
            titleSize: String?
        ) {
            self.type = type
            self.workflowId = workflowId
            self.customLinks = customLinks
            self.description = description
            self.inputs = inputs
            self.time = time
            self.title = title
            self.titleAlign = titleAlign
            self.titleSize = titleSize
        }
    }
}

extension Datadog.RunWorkflowWidgetDefinition.TitleAlign {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "center": .center
            case "left": .left
            case "right": .right
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .center: "center"
        case .left: "left"
        case .right: "right"
        case .other(let value): value
        }
    }
}

extension Datadog.RunWorkflowWidgetDefinition.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RunWorkflowWidgetDefinition {
    public enum TitleAlign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case center
        case left
        case right
        case other(String)
    }
}

extension Datadog.RunWorkflowWidgetDefinition {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case runWorkflow = "run_workflow"
    }
}
