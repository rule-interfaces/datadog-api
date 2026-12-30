public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentUserDefinedRoleIncidentTypeRelationshipData: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var type: String

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: String) {
            self.id = id
            self.type = type
        }
    }
}
