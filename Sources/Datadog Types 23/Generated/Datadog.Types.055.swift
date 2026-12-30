public import Datadog_Types_1
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NebiusCloudIntegrationAccountCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.NebiusCloudIntegrationAccountCreateAttributes
        public let type: Datadog.NebiusCloudIntegrationAccountCreateData.TypeValue

        public init(attributes: Datadog.NebiusCloudIntegrationAccountCreateAttributes) {
            self.attributes = attributes
            self.type = .integrationAccount
        }

        private init(attributes: Datadog.NebiusCloudIntegrationAccountCreateAttributes, type: Datadog.NebiusCloudIntegrationAccountCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.NebiusCloudIntegrationAccountCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.NebiusCloudIntegrationAccountCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationAccount = "integration-account"
    }
}
