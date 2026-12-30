public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsBanditScheduledEndFailureV2: Hashable, Sendable, JSON.Coded {
        public var failedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var reason: String

        public init(failedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, reason: String) {
            self.failedAt = failedAt
            self.reason = reason
        }
    }
}
