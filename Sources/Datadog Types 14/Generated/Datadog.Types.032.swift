public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringRuleHealthBatchGetRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityMonitoringRuleHealthBatchGetRequestAttributes
        public let type: Datadog.SecurityMonitoringRuleHealthBatchGetRequestData.TypeValue

        public init(attributes: Datadog.SecurityMonitoringRuleHealthBatchGetRequestAttributes) {
            self.attributes = attributes
            self.type = .batchGetRuleHealthRequest
        }

        private init(attributes: Datadog.SecurityMonitoringRuleHealthBatchGetRequestAttributes, type: Datadog.SecurityMonitoringRuleHealthBatchGetRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.SecurityMonitoringRuleHealthBatchGetRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityMonitoringRuleHealthBatchGetRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case batchGetRuleHealthRequest = "batch_get_rule_health_request"
    }
}
