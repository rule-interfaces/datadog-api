public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PointPlotProjection: Hashable, Sendable, JSON.Coded {
        public var dimensions: [Datadog.PointPlotProjectionDimension]
        public let type: Datadog.PointPlotProjection.TypeValue
        public var extraColumns: [String]?

        public init(dimensions: [Datadog.PointPlotProjectionDimension], extraColumns: [String]? = nil) {
            self.dimensions = dimensions
            self.extraColumns = extraColumns
            self.type = .pointPlot
        }

        private init(dimensions: [Datadog.PointPlotProjectionDimension], type: Datadog.PointPlotProjection.TypeValue, extraColumns: [String]?) {
            self.dimensions = dimensions
            self.type = type
            self.extraColumns = extraColumns
        }
    }
}

extension Datadog.PointPlotProjection.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.PointPlotProjection {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case pointPlot = "point_plot"
    }
}
