public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatabricksIntegrationAccountCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.DatabricksIntegrationAccountCreateAttributes
        public let type: Datadog.DatabricksIntegrationAccountCreateData.TypeValue

        public init(attributes: Datadog.DatabricksIntegrationAccountCreateAttributes) {
            self.attributes = attributes
            self.type = .integrationAccount
        }

        private init(attributes: Datadog.DatabricksIntegrationAccountCreateAttributes, type: Datadog.DatabricksIntegrationAccountCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.DatabricksIntegrationAccountCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DatabricksIntegrationAccountCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationAccount = "integration-account"
    }
}
