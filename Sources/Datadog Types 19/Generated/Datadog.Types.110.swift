public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceListData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.ServiceListData.TypeValue
        public var attributes: Datadog.ServiceListDataAttributes?
        public var id: String?

        public init(attributes: Datadog.ServiceListDataAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .servicesList
        }

        private init(type: Datadog.ServiceListData.TypeValue, attributes: Datadog.ServiceListDataAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.ServiceListData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ServiceListData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case servicesList = "services_list"
    }
}
