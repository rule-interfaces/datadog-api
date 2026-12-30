public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduleOnCallRespondersDataAttributes: Hashable, Sendable, JSON.Coded {
        public var scheduledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(scheduledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.scheduledAt = scheduledAt
        }
    }
}
