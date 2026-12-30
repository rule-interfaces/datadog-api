public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HeatgridLegend: Hashable, Sendable, JSON.Coded {
        public var showCaption: Bool?

        public init(showCaption: Bool? = nil) {
            self.showCaption = showCaption
        }
    }
}
