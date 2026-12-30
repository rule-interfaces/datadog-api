public import Datadog_Types_1
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NebiusCloudIntegrationAccountResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.NebiusCloudIntegrationAccountResponseAttributes
        public var id: String
        public let type: Datadog.NebiusCloudIntegrationAccountResponseData.TypeValue

        public init(attributes: Datadog.NebiusCloudIntegrationAccountResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .integrationAccount
        }

        private init(attributes: Datadog.NebiusCloudIntegrationAccountResponseAttributes, id: String, type: Datadog.NebiusCloudIntegrationAccountResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.NebiusCloudIntegrationAccountResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.NebiusCloudIntegrationAccountResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationAccount = "integration-account"
    }
}
