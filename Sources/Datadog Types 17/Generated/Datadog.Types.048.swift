public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GitHubCostsIntegrationAccountCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.GitHubCostsIntegrationAccountCreateAttributes
        public let type: Datadog.GitHubCostsIntegrationAccountCreateData.TypeValue

        public init(attributes: Datadog.GitHubCostsIntegrationAccountCreateAttributes) {
            self.attributes = attributes
            self.type = .integrationAccount
        }

        private init(attributes: Datadog.GitHubCostsIntegrationAccountCreateAttributes, type: Datadog.GitHubCostsIntegrationAccountCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.GitHubCostsIntegrationAccountCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GitHubCostsIntegrationAccountCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationAccount = "integration-account"
    }
}
