public import Coder
public import Datadog_Types_1
public import Datadog_Types_4
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentUserDefinedRoleDataAttributesResponse: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var policy: Datadog.IncidentUserDefinedRolePolicy
        public var description: String?

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            policy: Datadog.IncidentUserDefinedRolePolicy,
            description: String? = nil
        ) {
            self.created = created
            self.modified = modified
            self.name = name
            self.policy = policy
            self.description = description
        }
    }
}
