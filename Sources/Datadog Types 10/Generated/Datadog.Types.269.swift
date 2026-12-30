public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Component: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var properties: Datadog.ComponentProperties
        public var type: Datadog.Component.TypeValue
        public var events: [Datadog.AppBuilderEvent]?
        public var id: String?

        public init(name: String, properties: Datadog.ComponentProperties, type: Datadog.Component.TypeValue, events: [Datadog.AppBuilderEvent]? = nil, id: String? = nil) {
            self.name = name
            self.properties = properties
            self.type = type
            self.events = events
            self.id = id
        }
    }
}

extension Datadog.Component.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "table": .table
            case "textInput": .textInput
            case "textArea": .textArea
            case "button": .button
            case "text": .text
            case "select": .select
            case "modal": .modal
            case "schemaForm": .schemaForm
            case "checkbox": .checkbox
            case "tabs": .tabs
            case "vegaChart": .vegaChart
            case "radioButtons": .radioButtons
            case "numberInput": .numberInput
            case "fileInput": .fileInput
            case "jsonInput": .jsonInput
            case "gridCell": .gridCell
            case "dateRangePicker": .dateRangePicker
            case "search": .search
            case "container": .container
            case "calloutValue": .calloutValue
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .table: "table"
        case .textInput: "textInput"
        case .textArea: "textArea"
        case .button: "button"
        case .text: "text"
        case .select: "select"
        case .modal: "modal"
        case .schemaForm: "schemaForm"
        case .checkbox: "checkbox"
        case .tabs: "tabs"
        case .vegaChart: "vegaChart"
        case .radioButtons: "radioButtons"
        case .numberInput: "numberInput"
        case .fileInput: "fileInput"
        case .jsonInput: "jsonInput"
        case .gridCell: "gridCell"
        case .dateRangePicker: "dateRangePicker"
        case .search: "search"
        case .container: "container"
        case .calloutValue: "calloutValue"
        case .other(let value): value
        }
    }
}

extension Datadog.Component {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case table
        case textInput
        case textArea
        case button
        case text
        case select
        case modal
        case schemaForm
        case checkbox
        case tabs
        case vegaChart
        case radioButtons
        case numberInput
        case fileInput
        case jsonInput
        case gridCell
        case dateRangePicker
        case search
        case container
        case calloutValue
        case other(String)
    }
}
