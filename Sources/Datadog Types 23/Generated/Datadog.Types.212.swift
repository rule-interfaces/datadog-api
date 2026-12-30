public import Datadog_Types_1
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnowflakeIntegrationAccountResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SnowflakeIntegrationAccountResponseAttributes
        public var id: String
        public let type: Datadog.SnowflakeIntegrationAccountResponseData.TypeValue

        public init(attributes: Datadog.SnowflakeIntegrationAccountResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .integrationAccount
        }

        private init(attributes: Datadog.SnowflakeIntegrationAccountResponseAttributes, id: String, type: Datadog.SnowflakeIntegrationAccountResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.SnowflakeIntegrationAccountResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SnowflakeIntegrationAccountResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationAccount = "integration-account"
    }
}
