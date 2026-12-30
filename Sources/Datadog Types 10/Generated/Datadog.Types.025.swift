public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudIntegrationAccountCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CloudIntegrationAccountCreateAttributes
        public let type: Datadog.CloudIntegrationAccountCreateData.TypeValue

        public init(attributes: Datadog.CloudIntegrationAccountCreateAttributes) {
            self.attributes = attributes
            self.type = .account
        }

        private init(attributes: Datadog.CloudIntegrationAccountCreateAttributes, type: Datadog.CloudIntegrationAccountCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.CloudIntegrationAccountCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CloudIntegrationAccountCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case account
    }
}
