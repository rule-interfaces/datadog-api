public import Coder
public import Datadog_Types_1
public import Datadog_Types_18
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMApplication: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.RUMApplicationAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.RUMApplication.TypeValue

        public init(attributes: Datadog.RUMApplicationAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .rumApplication
        }

        private init(attributes: Datadog.RUMApplicationAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.RUMApplication.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.RUMApplication.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RUMApplication {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rumApplication = "rum_application"
    }
}
