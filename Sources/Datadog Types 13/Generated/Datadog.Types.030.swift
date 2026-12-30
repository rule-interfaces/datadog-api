public import Coder
public import Datadog_Types_1
public import Datadog_Types_6
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMApplicationUpdate: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.RUMApplicationUpdate.TypeValue
        public var attributes: Datadog.RUMApplicationUpdateAttributes?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, attributes: Datadog.RUMApplicationUpdateAttributes? = nil) {
            self.id = id
            self.attributes = attributes
            self.type = .rumApplicationUpdate
        }

        private init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.RUMApplicationUpdate.TypeValue, attributes: Datadog.RUMApplicationUpdateAttributes?) {
            self.id = id
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.RUMApplicationUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RUMApplicationUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rumApplicationUpdate = "rum_application_update"
    }
}
