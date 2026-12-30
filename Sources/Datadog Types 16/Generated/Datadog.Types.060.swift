public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateTenancyConfigData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.CreateTenancyConfigData.TypeValue
        public var attributes: Datadog.CreateTenancyConfigDataAttributes?

        public init(id: String, attributes: Datadog.CreateTenancyConfigDataAttributes? = nil) {
            self.id = id
            self.attributes = attributes
            self.type = .ociTenancy
        }

        private init(id: String, type: Datadog.CreateTenancyConfigData.TypeValue, attributes: Datadog.CreateTenancyConfigDataAttributes?) {
            self.id = id
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.CreateTenancyConfigData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CreateTenancyConfigData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ociTenancy = "oci_tenancy"
    }
}
