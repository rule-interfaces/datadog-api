public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringRuleHygieneActionBatchRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityMonitoringRuleHygieneActionBatchRequestAttributes
        public let type: Datadog.SecurityMonitoringRuleHygieneActionBatchRequestData.TypeValue

        public init(attributes: Datadog.SecurityMonitoringRuleHygieneActionBatchRequestAttributes) {
            self.attributes = attributes
            self.type = .batchRuleHygieneActionRequest
        }

        private init(attributes: Datadog.SecurityMonitoringRuleHygieneActionBatchRequestAttributes, type: Datadog.SecurityMonitoringRuleHygieneActionBatchRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.SecurityMonitoringRuleHygieneActionBatchRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityMonitoringRuleHygieneActionBatchRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case batchRuleHygieneActionRequest = "batch_rule_hygiene_action_request"
    }
}
