import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormUiDefinitionUiTheme: Hashable, Sendable, JSON.Coded {
        @Named("primaryColor")
        public var primaryColor: Datadog.FormUiDefinitionUiTheme.PrimaryColor?

        public init(primaryColor: Datadog.FormUiDefinitionUiTheme.PrimaryColor? = nil) {
            self.primaryColor = primaryColor
        }
    }
}

extension Datadog.FormUiDefinitionUiTheme.PrimaryColor {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "gray": .gray
            case "red": .red
            case "orange": .orange
            case "yellow": .yellow
            case "green": .green
            case "light-blue": .lightBlue
            case "dark-blue": .darkBlue
            case "magenta": .magenta
            case "indigo": .indigo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gray: "gray"
        case .red: "red"
        case .orange: "orange"
        case .yellow: "yellow"
        case .green: "green"
        case .lightBlue: "light-blue"
        case .darkBlue: "dark-blue"
        case .magenta: "magenta"
        case .indigo: "indigo"
        case .other(let value): value
        }
    }
}

extension Datadog.FormUiDefinitionUiTheme {
    public enum PrimaryColor: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gray
        case red
        case orange
        case yellow
        case green
        case lightBlue
        case darkBlue
        case magenta
        case indigo
        case other(String)
    }
}
