public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntityIntegrationConfigData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.EntityIntegrationConfigAttributes
        public var id: String
        public let type: Datadog.EntityIntegrationConfigData.TypeValue

        public init(attributes: Datadog.EntityIntegrationConfigAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .entityIntegrationConfigs
        }

        private init(attributes: Datadog.EntityIntegrationConfigAttributes, id: String, type: Datadog.EntityIntegrationConfigData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.EntityIntegrationConfigData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.EntityIntegrationConfigData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case entityIntegrationConfigs = "entity_integration_configs"
    }
}
