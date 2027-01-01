public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMAggregateBucketValueTimeseriesPoint: Hashable, Sendable, JSON.Coded {
        public var time: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var value: Double?

        public init(time: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, value: Double? = nil) {
            self.time = time
            self.value = value
        }
    }
}
