public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GeomapWidgetDefinitionView: Hashable, Sendable, JSON.Coded {
        public var focus: String

        public init(focus: String) {
            self.focus = focus
        }
    }
}
