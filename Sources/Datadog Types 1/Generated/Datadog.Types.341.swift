public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnnotationDisplayBounds: Hashable, Sendable, JSON.Coded {
        public var height: Double?
        public var width: Double?
        public var x: Double?
        public var y: Double?

        public init(height: Double? = nil, width: Double? = nil, x: Double? = nil, y: Double? = nil) {
            self.height = height
            self.width = width
            self.x = x
            self.y = y
        }
    }
}
