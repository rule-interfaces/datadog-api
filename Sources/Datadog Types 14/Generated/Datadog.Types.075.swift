public import Coder
public import Datadog_Types_1
public import Datadog_Types_7
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceNowBusinessServiceData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ServiceNowBusinessServiceAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.ServiceNowBusinessServiceData.TypeValue

        public init(attributes: Datadog.ServiceNowBusinessServiceAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .businessServices
        }

        private init(attributes: Datadog.ServiceNowBusinessServiceAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.ServiceNowBusinessServiceData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.ServiceNowBusinessServiceData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ServiceNowBusinessServiceData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case businessServices = "business_services"
    }
}
