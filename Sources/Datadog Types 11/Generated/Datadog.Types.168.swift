public import Coder
public import Datadog_Types_1
public import Datadog_Types_4
import Form_IETF_RFC_3339
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentHandleAttributesResponse: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var fields: Datadog.IncidentHandleAttributesFields
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String

        public init(createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, fields: Datadog.IncidentHandleAttributesFields, modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, name: String) {
            self.createdAt = createdAt
            self.fields = fields
            self.modifiedAt = modifiedAt
            self.name = name
        }
    }
}
