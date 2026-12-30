public import Coder
public import Datadog_Types_1
import Form_IETF_RFC_3339
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentImpactPatchAttributes: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var endAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var fields: JSON?
        public var startAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(description: String? = nil, endAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, fields: JSON? = nil, startAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.description = description
            self.endAt = endAt
            self.fields = fields
            self.startAt = startAt
        }
    }
}
