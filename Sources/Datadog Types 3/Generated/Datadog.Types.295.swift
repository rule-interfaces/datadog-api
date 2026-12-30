public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GeomapWidgetRequestStyle: Hashable, Sendable, JSON.Coded {
        public var colorBy: String?

        public init(colorBy: String? = nil) {
            self.colorBy = colorBy
        }
    }
}
