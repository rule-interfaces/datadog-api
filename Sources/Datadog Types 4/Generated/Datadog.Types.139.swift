public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentResponderDataAttributesResponse: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var isBillable: Bool
        public var modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var externalId: String?
        public var externalSource: String?
        public var lastActive: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var meta: JSON?

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            isBillable: Bool,
            modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            externalId: String? = nil,
            externalSource: String? = nil,
            lastActive: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            meta: JSON? = nil
        ) {
            self.created = created
            self.isBillable = isBillable
            self.modified = modified
            self.externalId = externalId
            self.externalSource = externalSource
            self.lastActive = lastActive
            self.meta = meta
        }
    }
}
