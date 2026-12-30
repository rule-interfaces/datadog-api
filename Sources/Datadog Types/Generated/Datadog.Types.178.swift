public import Datadog_Types_1
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScatterPlotWidgetDefinitionRequests: Hashable, Sendable, JSON.Coded {
        public var table: Datadog.ScatterplotTableRequest?
        public var x: Datadog.ScatterPlotRequest?
        public var y: Datadog.ScatterPlotRequest?

        @inline(never)
        public init(table: Datadog.ScatterplotTableRequest? = nil, x: Datadog.ScatterPlotRequest? = nil, y: Datadog.ScatterPlotRequest? = nil) {
            self.table = table
            self.x = x
            self.y = y
        }
    }
}
