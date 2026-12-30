public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppKeyRegistrationData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.AppKeyRegistrationData.TypeValue
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.id = id
            self.type = .appKeyRegistration
        }

        private init(type: Datadog.AppKeyRegistrationData.TypeValue, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?) {
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.AppKeyRegistrationData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AppKeyRegistrationData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appKeyRegistration = "app_key_registration"
    }
}
