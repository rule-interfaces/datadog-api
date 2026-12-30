public import Datadog_Types_1
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnowflakeIntegrationAccountCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SnowflakeIntegrationAccountCreateAttributes
        public let type: Datadog.SnowflakeIntegrationAccountCreateData.TypeValue

        public init(attributes: Datadog.SnowflakeIntegrationAccountCreateAttributes) {
            self.attributes = attributes
            self.type = .integrationAccount
        }

        private init(attributes: Datadog.SnowflakeIntegrationAccountCreateAttributes, type: Datadog.SnowflakeIntegrationAccountCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.SnowflakeIntegrationAccountCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SnowflakeIntegrationAccountCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationAccount = "integration-account"
    }
}
