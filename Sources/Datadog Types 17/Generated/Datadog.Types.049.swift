public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GitHubCostsIntegrationAccountUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.GitHubCostsIntegrationAccountUpdateAttributes
        public var id: String
        public let type: Datadog.GitHubCostsIntegrationAccountUpdateData.TypeValue

        public init(attributes: Datadog.GitHubCostsIntegrationAccountUpdateAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .integrationAccount
        }

        private init(attributes: Datadog.GitHubCostsIntegrationAccountUpdateAttributes, id: String, type: Datadog.GitHubCostsIntegrationAccountUpdateData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.GitHubCostsIntegrationAccountUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GitHubCostsIntegrationAccountUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationAccount = "integration-account"
    }
}
