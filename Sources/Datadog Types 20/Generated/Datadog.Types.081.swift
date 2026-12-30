public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ElasticCloudIntegrationAccountUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ElasticCloudIntegrationAccountUpdateAttributes
        public var id: String
        public let type: Datadog.ElasticCloudIntegrationAccountUpdateData.TypeValue

        public init(attributes: Datadog.ElasticCloudIntegrationAccountUpdateAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .integrationAccount
        }

        private init(attributes: Datadog.ElasticCloudIntegrationAccountUpdateAttributes, id: String, type: Datadog.ElasticCloudIntegrationAccountUpdateData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.ElasticCloudIntegrationAccountUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ElasticCloudIntegrationAccountUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationAccount = "integration-account"
    }
}
