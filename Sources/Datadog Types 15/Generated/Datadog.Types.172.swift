public import Coder
public import Datadog_Types_1
public import Datadog_Types_8
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamHierarchyMemberUser: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.UserAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.TeamHierarchyMemberUser.TypeValue

        public init(attributes: Datadog.UserAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .users
        }

        private init(attributes: Datadog.UserAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.TeamHierarchyMemberUser.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.TeamHierarchyMemberUser.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TeamHierarchyMemberUser {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case users
    }
}
