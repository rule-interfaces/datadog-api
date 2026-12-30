public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TriggerInvestigationResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.TriggerInvestigationResponseDataAttributes
        public var id: String
        public let type: Datadog.TriggerInvestigationResponseData.TypeValue

        public init(attributes: Datadog.TriggerInvestigationResponseDataAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .triggerInvestigationResponse
        }

        private init(attributes: Datadog.TriggerInvestigationResponseDataAttributes, id: String, type: Datadog.TriggerInvestigationResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.TriggerInvestigationResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TriggerInvestigationResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case triggerInvestigationResponse = "trigger_investigation_response"
    }
}
