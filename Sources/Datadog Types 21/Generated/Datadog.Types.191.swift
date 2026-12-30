public import Coder
public import Datadog_Types_1
public import Datadog_Types_18
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMApplicationList: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.RUMApplicationListAttributes
        public let type: Datadog.RUMApplicationList.TypeValue
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(attributes: Datadog.RUMApplicationListAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .rumApplication
        }

        private init(attributes: Datadog.RUMApplicationListAttributes, type: Datadog.RUMApplicationList.TypeValue, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?) {
            self.attributes = attributes
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.RUMApplicationList.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RUMApplicationList {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rumApplication = "rum_application"
    }
}
