public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WidgetLayout: Hashable, Sendable, JSON.Coded {
        public var height: Int64
        public var width: Int64
        public var x: Int64
        public var y: Int64
        public var isColumnBreak: Bool?

        public init(height: Int64, width: Int64, x: Int64, y: Int64, isColumnBreak: Bool? = nil) {
            self.height = height
            self.width = width
            self.x = x
            self.y = y
            self.isColumnBreak = isColumnBreak
        }
    }
}
