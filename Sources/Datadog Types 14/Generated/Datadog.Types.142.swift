public import Coder
public import Datadog_Types_1
public import Datadog_Types_8
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusPagesUser: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.StatusPagesUser.TypeValue
        public var attributes: Datadog.StatusPagesUserAttributes?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(attributes: Datadog.StatusPagesUserAttributes? = nil, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .users
        }

        private init(type: Datadog.StatusPagesUser.TypeValue, attributes: Datadog.StatusPagesUserAttributes?, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.StatusPagesUser.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.StatusPagesUser {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case users
    }
}
