public import Coder
public import Datadog_Types_1
public import Datadog_Types_8
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageTopAvgMetricsMetadata: Hashable, Sendable, JSON.Coded {
        public var day: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var month: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var pagination: Datadog.UsageTopAvgMetricsPagination?

        public init(day: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, month: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, pagination: Datadog.UsageTopAvgMetricsPagination? = nil) {
            self.day = day
            self.month = month
            self.pagination = pagination
        }
    }
}
