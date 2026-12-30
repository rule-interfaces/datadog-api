public import Coder
public import Datadog_Types_1
public import Datadog_Types_7
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceNowUserData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ServiceNowUserAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.ServiceNowUserData.TypeValue

        public init(attributes: Datadog.ServiceNowUserAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .users
        }

        private init(attributes: Datadog.ServiceNowUserAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.ServiceNowUserData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.ServiceNowUserData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ServiceNowUserData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case users
    }
}
