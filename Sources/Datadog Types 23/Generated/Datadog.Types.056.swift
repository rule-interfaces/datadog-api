public import Datadog_Types_1
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NebiusCloudIntegrationAccountUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.NebiusCloudIntegrationAccountUpdateAttributes
        public var id: String
        public let type: Datadog.NebiusCloudIntegrationAccountUpdateData.TypeValue

        public init(attributes: Datadog.NebiusCloudIntegrationAccountUpdateAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .integrationAccount
        }

        private init(attributes: Datadog.NebiusCloudIntegrationAccountUpdateAttributes, id: String, type: Datadog.NebiusCloudIntegrationAccountUpdateData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.NebiusCloudIntegrationAccountUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.NebiusCloudIntegrationAccountUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationAccount = "integration-account"
    }
}
