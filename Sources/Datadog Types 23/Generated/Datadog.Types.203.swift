public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatabricksIntegrationAccountResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.DatabricksIntegrationAccountResponseAttributes
        public var id: String
        public let type: Datadog.DatabricksIntegrationAccountResponseData.TypeValue

        public init(attributes: Datadog.DatabricksIntegrationAccountResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .integrationAccount
        }

        private init(attributes: Datadog.DatabricksIntegrationAccountResponseAttributes, id: String, type: Datadog.DatabricksIntegrationAccountResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.DatabricksIntegrationAccountResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DatabricksIntegrationAccountResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationAccount = "integration-account"
    }
}
