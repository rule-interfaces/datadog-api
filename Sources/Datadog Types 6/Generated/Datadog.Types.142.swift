public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMCrossProductSamplingUpdate: Hashable, Sendable, JSON.Coded {
        public var traceEnabled: Bool?
        public var traceSampleRate: Double?

        public init(traceEnabled: Bool? = nil, traceSampleRate: Double? = nil) {
            self.traceEnabled = traceEnabled
            self.traceSampleRate = traceSampleRate
        }
    }
}
