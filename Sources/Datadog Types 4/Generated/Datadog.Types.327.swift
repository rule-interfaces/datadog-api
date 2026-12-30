public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListStreamColumn: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var width: Datadog.ListStreamColumn.Width

        public init(field: String, width: Datadog.ListStreamColumn.Width) {
            self.field = field
            self.width = width
        }
    }
}

extension Datadog.ListStreamColumn.Width {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "compact": .compact
            case "full": .full
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .compact: "compact"
        case .full: "full"
        case .other(let value): value
        }
    }
}

extension Datadog.ListStreamColumn {
    public enum Width: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case compact
        case full
        case other(String)
    }
}
