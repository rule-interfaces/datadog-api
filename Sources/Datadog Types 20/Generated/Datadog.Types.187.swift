public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreWeaveCloudIntegrationAccountResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CoreWeaveCloudIntegrationAccountResponseAttributes
        public var id: String
        public let type: Datadog.CoreWeaveCloudIntegrationAccountResponseData.TypeValue

        public init(attributes: Datadog.CoreWeaveCloudIntegrationAccountResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .integrationAccount
        }

        private init(attributes: Datadog.CoreWeaveCloudIntegrationAccountResponseAttributes, id: String, type: Datadog.CoreWeaveCloudIntegrationAccountResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.CoreWeaveCloudIntegrationAccountResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CoreWeaveCloudIntegrationAccountResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationAccount = "integration-account"
    }
}
