public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorDowntimeMatchResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var groups: [String]?
        public var scope: String?
        public var start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, groups: [String]? = nil, scope: String? = nil, start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.end = end
            self.groups = groups
            self.scope = scope
            self.start = start
        }
    }
}
