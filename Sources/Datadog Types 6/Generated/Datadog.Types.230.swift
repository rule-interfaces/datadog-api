public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMCrossProductSampling: Hashable, Sendable, JSON.Coded {
        public var sessionReplayEnabled: Bool?
        public var sessionReplaySampleRate: Double?
        public var traceEnabled: Bool?
        public var traceSampleRate: Double?

        public init(sessionReplayEnabled: Bool? = nil, sessionReplaySampleRate: Double? = nil, traceEnabled: Bool? = nil, traceSampleRate: Double? = nil) {
            self.sessionReplayEnabled = sessionReplayEnabled
            self.sessionReplaySampleRate = sessionReplaySampleRate
            self.traceEnabled = traceEnabled
            self.traceSampleRate = traceSampleRate
        }
    }
}
