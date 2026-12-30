public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TwilioIntegrationAccountUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.TwilioIntegrationAccountUpdateAttributes
        public var id: String
        public let type: Datadog.TwilioIntegrationAccountUpdateData.TypeValue

        public init(attributes: Datadog.TwilioIntegrationAccountUpdateAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .integrationAccount
        }

        private init(attributes: Datadog.TwilioIntegrationAccountUpdateAttributes, id: String, type: Datadog.TwilioIntegrationAccountUpdateData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.TwilioIntegrationAccountUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TwilioIntegrationAccountUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationAccount = "integration-account"
    }
}
