public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreWeaveCloudIntegrationAccountUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CoreWeaveCloudIntegrationAccountUpdateAttributes
        public var id: String
        public let type: Datadog.CoreWeaveCloudIntegrationAccountUpdateData.TypeValue

        public init(attributes: Datadog.CoreWeaveCloudIntegrationAccountUpdateAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .integrationAccount
        }

        private init(attributes: Datadog.CoreWeaveCloudIntegrationAccountUpdateAttributes, id: String, type: Datadog.CoreWeaveCloudIntegrationAccountUpdateData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.CoreWeaveCloudIntegrationAccountUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CoreWeaveCloudIntegrationAccountUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationAccount = "integration-account"
    }
}
