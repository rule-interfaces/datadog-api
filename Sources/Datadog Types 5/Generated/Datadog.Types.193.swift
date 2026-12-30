public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotebookAbsoluteTime: Hashable, Sendable, JSON.Coded {
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var live: Bool?

        public init(end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, live: Bool? = nil) {
            self.end = end
            self.start = start
            self.live = live
        }
    }
}
