public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntityIntegrationConfigRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.EntityIntegrationConfigRequestAttributes
        public let type: Datadog.EntityIntegrationConfigRequestData.TypeValue

        public init(attributes: Datadog.EntityIntegrationConfigRequestAttributes) {
            self.attributes = attributes
            self.type = .entityIntegrationConfigRequests
        }

        private init(attributes: Datadog.EntityIntegrationConfigRequestAttributes, type: Datadog.EntityIntegrationConfigRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.EntityIntegrationConfigRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.EntityIntegrationConfigRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case entityIntegrationConfigRequests = "entity_integration_config_requests"
    }
}
