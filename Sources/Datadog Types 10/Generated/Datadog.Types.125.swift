public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerOrgDisableResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CustomerOrgDisableResponseAttributes
        public var id: String
        public let type: Datadog.CustomerOrgDisableResponseData.TypeValue

        public init(attributes: Datadog.CustomerOrgDisableResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .orgDisable
        }

        private init(attributes: Datadog.CustomerOrgDisableResponseAttributes, id: String, type: Datadog.CustomerOrgDisableResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.CustomerOrgDisableResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CustomerOrgDisableResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case orgDisable = "org_disable"
    }
}
