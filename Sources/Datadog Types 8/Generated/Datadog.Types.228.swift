public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestResultDeviceResolution: Hashable, Sendable, JSON.Coded {
        public var height: Int64?
        public var pixelRatio: Double?
        public var width: Int64?

        public init(height: Int64? = nil, pixelRatio: Double? = nil, width: Int64? = nil) {
            self.height = height
            self.pixelRatio = pixelRatio
            self.width = width
        }
    }
}
