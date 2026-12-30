public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScaRequestDataAttributesScanStartTimestamp: Hashable, Sendable, JSON.Coded {
        public var nanos: Int32?
        public var seconds: Int64?

        public init(nanos: Int32? = nil, seconds: Int64? = nil) {
            self.nanos = nanos
            self.seconds = seconds
        }
    }
}
