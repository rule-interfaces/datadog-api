public import Coder
public import Datadog_Types_1
import Form_IETF_RFC_3339
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentImpactAttributes: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var startAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var fields: JSON?
        public var impactType: String?
        public var modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            description: String,
            startAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            fields: JSON? = nil,
            impactType: String? = nil,
            modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.description = description
            self.startAt = startAt
            self.created = created
            self.endAt = endAt
            self.fields = fields
            self.impactType = impactType
            self.modified = modified
        }
    }
}
