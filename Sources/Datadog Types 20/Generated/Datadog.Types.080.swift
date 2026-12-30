public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ElasticCloudIntegrationAccountCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ElasticCloudIntegrationAccountCreateAttributes
        public let type: Datadog.ElasticCloudIntegrationAccountCreateData.TypeValue

        public init(attributes: Datadog.ElasticCloudIntegrationAccountCreateAttributes) {
            self.attributes = attributes
            self.type = .integrationAccount
        }

        private init(attributes: Datadog.ElasticCloudIntegrationAccountCreateAttributes, type: Datadog.ElasticCloudIntegrationAccountCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.ElasticCloudIntegrationAccountCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ElasticCloudIntegrationAccountCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationAccount = "integration-account"
    }
}
