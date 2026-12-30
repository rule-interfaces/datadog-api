public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreWeaveCloudIntegrationAccountCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CoreWeaveCloudIntegrationAccountCreateAttributes
        public let type: Datadog.CoreWeaveCloudIntegrationAccountCreateData.TypeValue

        public init(attributes: Datadog.CoreWeaveCloudIntegrationAccountCreateAttributes) {
            self.attributes = attributes
            self.type = .integrationAccount
        }

        private init(attributes: Datadog.CoreWeaveCloudIntegrationAccountCreateAttributes, type: Datadog.CoreWeaveCloudIntegrationAccountCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.CoreWeaveCloudIntegrationAccountCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CoreWeaveCloudIntegrationAccountCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationAccount = "integration-account"
    }
}
