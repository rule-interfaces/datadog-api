public import Coder
public import Datadog_Types_1
import Form_IETF_RFC_3339
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentImpactCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var startAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var endAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var fields: JSON?

        public init(description: String, startAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, endAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, fields: JSON? = nil) {
            self.description = description
            self.startAt = startAt
            self.endAt = endAt
            self.fields = fields
        }
    }
}
