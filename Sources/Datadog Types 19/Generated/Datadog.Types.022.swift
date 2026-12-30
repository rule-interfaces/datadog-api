public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateTenancyConfigData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.UpdateTenancyConfigData.TypeValue
        public var attributes: Datadog.UpdateTenancyConfigDataAttributes?

        public init(id: String, attributes: Datadog.UpdateTenancyConfigDataAttributes? = nil) {
            self.id = id
            self.attributes = attributes
            self.type = .ociTenancy
        }

        private init(id: String, type: Datadog.UpdateTenancyConfigData.TypeValue, attributes: Datadog.UpdateTenancyConfigDataAttributes?) {
            self.id = id
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.UpdateTenancyConfigData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.UpdateTenancyConfigData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ociTenancy = "oci_tenancy"
    }
}
