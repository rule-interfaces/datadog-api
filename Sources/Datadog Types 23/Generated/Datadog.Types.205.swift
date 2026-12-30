public import Datadog_Types_1
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GitHubCostsIntegrationAccountResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.GitHubCostsIntegrationAccountResponseAttributes
        public var id: String
        public let type: Datadog.GitHubCostsIntegrationAccountResponseData.TypeValue

        public init(attributes: Datadog.GitHubCostsIntegrationAccountResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .integrationAccount
        }

        private init(attributes: Datadog.GitHubCostsIntegrationAccountResponseAttributes, id: String, type: Datadog.GitHubCostsIntegrationAccountResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.GitHubCostsIntegrationAccountResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GitHubCostsIntegrationAccountResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationAccount = "integration-account"
    }
}
