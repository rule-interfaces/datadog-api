public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMCrossProductSamplingCreate: Hashable, Sendable, JSON.Coded {
        public var traceSampleRate: Double
        public var traceEnabled: Bool?

        public init(traceSampleRate: Double, traceEnabled: Bool? = nil) {
            self.traceSampleRate = traceSampleRate
            self.traceEnabled = traceEnabled
        }
    }
}
