public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HostMapWidgetProjectionDimensionMapping: Hashable, Sendable, JSON.Coded {
        public var column: String
        public var dimension: Datadog.HostMapWidgetProjectionDimensionMapping.Dimension
        public var alias: String?
        public var numberFormat: Datadog.WidgetNumberFormat?

        public init(column: String, dimension: Datadog.HostMapWidgetProjectionDimensionMapping.Dimension, alias: String? = nil, numberFormat: Datadog.WidgetNumberFormat? = nil) {
            self.column = column
            self.dimension = dimension
            self.alias = alias
            self.numberFormat = numberFormat
        }
    }
}

extension Datadog.HostMapWidgetProjectionDimensionMapping.Dimension {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "node": .node
            case "fill": .fill
            case "size": .size
            case "group": .group
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .node: "node"
        case .fill: "fill"
        case .size: "size"
        case .group: "group"
        case .other(let value): value
        }
    }
}

extension Datadog.HostMapWidgetProjectionDimensionMapping {
    public enum Dimension: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case node
        case fill
        case size
        case group
        case other(String)
    }
}
