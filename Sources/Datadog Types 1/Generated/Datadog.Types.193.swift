public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppBuilderEvent: Hashable, Sendable, JSON.Coded {
        public var name: Datadog.AppBuilderEvent.Name?
        public var type: Datadog.AppBuilderEvent.TypeValue?
        @Rest
        public var additional: [String: JSON]

        public init(name: Datadog.AppBuilderEvent.Name? = nil, type: Datadog.AppBuilderEvent.TypeValue? = nil, additional: [String: JSON] = [:]) {
            self.name = name
            self.type = type
            self.additional = additional
        }
    }
}

extension Datadog.AppBuilderEvent.Name {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pageChange": .pageChange
            case "tableRowClick": .tableRowClick
            case "_tableRowButtonClick": .tableRowButtonClick
            case "change": .change
            case "submit": .submit
            case "click": .click
            case "toggleOpen": .toggleOpen
            case "close": .close
            case "open": .open
            case "executionFinished": .executionFinished
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pageChange: "pageChange"
        case .tableRowClick: "tableRowClick"
        case .tableRowButtonClick: "_tableRowButtonClick"
        case .change: "change"
        case .submit: "submit"
        case .click: "click"
        case .toggleOpen: "toggleOpen"
        case .close: "close"
        case .open: "open"
        case .executionFinished: "executionFinished"
        case .other(let value): value
        }
    }
}

extension Datadog.AppBuilderEvent.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "custom": .custom
            case "setComponentState": .setComponentState
            case "triggerQuery": .triggerQuery
            case "openModal": .openModal
            case "closeModal": .closeModal
            case "openUrl": .openUrl
            case "downloadFile": .downloadFile
            case "setStateVariableValue": .setStateVariableValue
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .custom: "custom"
        case .setComponentState: "setComponentState"
        case .triggerQuery: "triggerQuery"
        case .openModal: "openModal"
        case .closeModal: "closeModal"
        case .openUrl: "openUrl"
        case .downloadFile: "downloadFile"
        case .setStateVariableValue: "setStateVariableValue"
        case .other(let value): value
        }
    }
}

extension Datadog.AppBuilderEvent {
    public enum Name: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pageChange
        case tableRowClick
        case tableRowButtonClick
        case change
        case submit
        case click
        case toggleOpen
        case close
        case open
        case executionFinished
        case other(String)
    }
}

extension Datadog.AppBuilderEvent {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case custom
        case setComponentState
        case triggerQuery
        case openModal
        case closeModal
        case openUrl
        case downloadFile
        case setStateVariableValue
        case other(String)
    }
}
