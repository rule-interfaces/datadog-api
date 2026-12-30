public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudIntegrationSchemaResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CloudIntegrationSchemaAttributes
        public var id: String
        public let type: Datadog.CloudIntegrationSchemaResponseData.TypeValue

        public init(attributes: Datadog.CloudIntegrationSchemaAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .integrationSchema
        }

        private init(attributes: Datadog.CloudIntegrationSchemaAttributes, id: String, type: Datadog.CloudIntegrationSchemaResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.CloudIntegrationSchemaResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CloudIntegrationSchemaResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationSchema = "integration-schema"
    }
}
