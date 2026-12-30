public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OverrideAttributes: Hashable, Sendable, JSON.Coded {
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var inactive: Bool?
        public var start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, inactive: Bool? = nil, start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.end = end
            self.inactive = inactive
            self.start = start
        }
    }
}
