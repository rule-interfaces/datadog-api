public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetentionCurveStyle: Hashable, Sendable, JSON.Coded {
        public var palette: String?

        public init(palette: String? = nil) {
            self.palette = palette
        }
    }
}
