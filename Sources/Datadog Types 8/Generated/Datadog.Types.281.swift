public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestResultBounds: Hashable, Sendable, JSON.Coded {
        public var height: Int64?
        public var width: Int64?
        public var x: Int64?
        public var y: Int64?

        public init(height: Int64? = nil, width: Int64? = nil, x: Int64? = nil, y: Int64? = nil) {
            self.height = height
            self.width = width
            self.x = x
            self.y = y
        }
    }
}
