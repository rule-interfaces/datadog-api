public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PointPlotProjectionDimension: Hashable, Sendable, JSON.Coded {
        public var column: String
        public var dimension: Datadog.PointPlotProjectionDimension.Dimension
        public var alias: String?

        public init(column: String, dimension: Datadog.PointPlotProjectionDimension.Dimension, alias: String? = nil) {
            self.column = column
            self.dimension = dimension
            self.alias = alias
        }
    }
}

extension Datadog.PointPlotProjectionDimension.Dimension {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "group": .group
            case "time": .time
            case "y": .y
            case "radius": .radius
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .group: "group"
        case .time: "time"
        case .y: "y"
        case .radius: "radius"
        case .other(let value): value
        }
    }
}

extension Datadog.PointPlotProjectionDimension {
    public enum Dimension: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case group
        case time
        case y
        case radius
        case other(String)
    }
}
