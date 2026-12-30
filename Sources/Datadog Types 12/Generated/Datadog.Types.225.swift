public import Coder
public import Datadog_Types_1
public import Datadog_Types_4
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsByRetentionMonthlyUsage: Hashable, Sendable, JSON.Coded {
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var usage: [Datadog.LogsRetentionSumUsage]?

        public init(date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, usage: [Datadog.LogsRetentionSumUsage]? = nil) {
            self.date = date
            self.usage = usage
        }
    }
}
