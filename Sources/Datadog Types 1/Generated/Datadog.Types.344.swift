public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApmStatsQueryColumnType: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var alias: String?
        public var cellDisplayMode: Datadog.ApmStatsQueryColumnType.CellDisplayMode?
        public var order: Datadog.ApmStatsQueryColumnType.Order?

        public init(name: String, alias: String? = nil, cellDisplayMode: Datadog.ApmStatsQueryColumnType.CellDisplayMode? = nil, order: Datadog.ApmStatsQueryColumnType.Order? = nil) {
            self.name = name
            self.alias = alias
            self.cellDisplayMode = cellDisplayMode
            self.order = order
        }
    }
}

extension Datadog.ApmStatsQueryColumnType.CellDisplayMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "number": .number
            case "bar": .bar
            case "trend": .trend
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .number: "number"
        case .bar: "bar"
        case .trend: "trend"
        case .other(let value): value
        }
    }
}

extension Datadog.ApmStatsQueryColumnType.Order {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "asc": .asc
            case "desc": .desc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .asc: "asc"
        case .desc: "desc"
        case .other(let value): value
        }
    }
}

extension Datadog.ApmStatsQueryColumnType {
    public enum CellDisplayMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case number
        case bar
        case trend
        case other(String)
    }
}

extension Datadog.ApmStatsQueryColumnType {
    public enum Order: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}
