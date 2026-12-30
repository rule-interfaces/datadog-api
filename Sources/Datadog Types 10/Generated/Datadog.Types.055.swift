public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerOrgDisableRequestData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.CustomerOrgDisableRequestData.TypeValue
        public var attributes: Datadog.CustomerOrgDisableRequestAttributes?
        public var id: String?

        public init(attributes: Datadog.CustomerOrgDisableRequestAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .customerOrgDisable
        }

        private init(type: Datadog.CustomerOrgDisableRequestData.TypeValue, attributes: Datadog.CustomerOrgDisableRequestAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.CustomerOrgDisableRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CustomerOrgDisableRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customerOrgDisable = "customer_org_disable"
    }
}
