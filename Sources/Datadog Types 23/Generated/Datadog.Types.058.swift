public import Datadog_Types_1
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnowflakeIntegrationAccountUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SnowflakeIntegrationAccountUpdateAttributes
        public var id: String
        public let type: Datadog.SnowflakeIntegrationAccountUpdateData.TypeValue

        public init(attributes: Datadog.SnowflakeIntegrationAccountUpdateAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .integrationAccount
        }

        private init(attributes: Datadog.SnowflakeIntegrationAccountUpdateAttributes, id: String, type: Datadog.SnowflakeIntegrationAccountUpdateData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.SnowflakeIntegrationAccountUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SnowflakeIntegrationAccountUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationAccount = "integration-account"
    }
}
