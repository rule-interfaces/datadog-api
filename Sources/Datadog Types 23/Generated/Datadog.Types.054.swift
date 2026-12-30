public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatabricksIntegrationAccountUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.DatabricksIntegrationAccountUpdateAttributes
        public var id: String
        public let type: Datadog.DatabricksIntegrationAccountUpdateData.TypeValue

        public init(attributes: Datadog.DatabricksIntegrationAccountUpdateAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .integrationAccount
        }

        private init(attributes: Datadog.DatabricksIntegrationAccountUpdateAttributes, id: String, type: Datadog.DatabricksIntegrationAccountUpdateData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.DatabricksIntegrationAccountUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DatabricksIntegrationAccountUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationAccount = "integration-account"
    }
}
