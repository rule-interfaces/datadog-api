public import Coder
public import Datadog_Types_1
public import Datadog_Types_4
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueWatchAttributes: Hashable, Sendable, JSON.Coded {
        public var action: Datadog.IssueWatchAction?
        public var condition: Datadog.IssueWatchCondition?
        public var startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var status: String?

        public init(action: Datadog.IssueWatchAction? = nil, condition: Datadog.IssueWatchCondition? = nil, startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, status: String? = nil) {
            self.action = action
            self.condition = condition
            self.startedAt = startedAt
            self.status = status
        }
    }
}
