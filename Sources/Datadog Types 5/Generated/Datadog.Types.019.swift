public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaintenanceWindowUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var endAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var query: String?
        public var startAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(endAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, name: String? = nil, query: String? = nil, startAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.endAt = endAt
            self.name = name
            self.query = query
            self.startAt = startAt
        }
    }
}
