public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TriggerInvestigationRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.TriggerInvestigationRequestDataAttributes
        public let type: Datadog.TriggerInvestigationRequestData.TypeValue

        public init(attributes: Datadog.TriggerInvestigationRequestDataAttributes) {
            self.attributes = attributes
            self.type = .triggerInvestigationRequest
        }

        private init(attributes: Datadog.TriggerInvestigationRequestDataAttributes, type: Datadog.TriggerInvestigationRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.TriggerInvestigationRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TriggerInvestigationRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case triggerInvestigationRequest = "trigger_investigation_request"
    }
}
