public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GCPUsageCostConfig: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.GCPUsageCostConfigAttributes
        public let type: Datadog.GCPUsageCostConfig.TypeValue
        public var id: String?

        public init(attributes: Datadog.GCPUsageCostConfigAttributes, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .gcpUcConfig
        }

        private init(attributes: Datadog.GCPUsageCostConfigAttributes, type: Datadog.GCPUsageCostConfig.TypeValue, id: String?) {
            self.attributes = attributes
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.GCPUsageCostConfig.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GCPUsageCostConfig {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gcpUcConfig = "gcp_uc_config"
    }
}
