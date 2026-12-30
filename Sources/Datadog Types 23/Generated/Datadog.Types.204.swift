public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ElasticCloudIntegrationAccountResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ElasticCloudIntegrationAccountResponseAttributes
        public var id: String
        public let type: Datadog.ElasticCloudIntegrationAccountResponseData.TypeValue

        @inline(never)
        public init(attributes: Datadog.ElasticCloudIntegrationAccountResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .integrationAccount
        }

        private init(attributes: Datadog.ElasticCloudIntegrationAccountResponseAttributes, id: String, type: Datadog.ElasticCloudIntegrationAccountResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.ElasticCloudIntegrationAccountResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ElasticCloudIntegrationAccountResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationAccount = "integration-account"
    }
}
