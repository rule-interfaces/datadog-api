public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LayerAttributesInterval: Hashable, Sendable, JSON.Coded {
        public var days: Int32?
        public var seconds: Int64?

        public init(days: Int32? = nil, seconds: Int64? = nil) {
            self.days = days
            self.seconds = seconds
        }
    }
}
