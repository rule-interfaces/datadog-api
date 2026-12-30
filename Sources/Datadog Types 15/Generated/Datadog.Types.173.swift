public import Coder
public import Datadog_Types_1
public import Datadog_Types_8
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamHierarchyMemberTeam: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.TeamHierarchyMemberTeam.TypeValue
        public var attributes: Datadog.TeamHierarchyMemberTeamAttributes?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, attributes: Datadog.TeamHierarchyMemberTeamAttributes? = nil) {
            self.id = id
            self.attributes = attributes
            self.type = .teams
        }

        private init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.TeamHierarchyMemberTeam.TypeValue, attributes: Datadog.TeamHierarchyMemberTeamAttributes?) {
            self.id = id
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.TeamHierarchyMemberTeam.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TeamHierarchyMemberTeam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teams
    }
}
