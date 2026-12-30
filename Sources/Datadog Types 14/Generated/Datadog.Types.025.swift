public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringSuppressionCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityMonitoringSuppressionCreateAttributes
        public let type: Datadog.SecurityMonitoringSuppressionCreateData.TypeValue

        public init(attributes: Datadog.SecurityMonitoringSuppressionCreateAttributes) {
            self.attributes = attributes
            self.type = .suppressions
        }

        private init(attributes: Datadog.SecurityMonitoringSuppressionCreateAttributes, type: Datadog.SecurityMonitoringSuppressionCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.SecurityMonitoringSuppressionCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityMonitoringSuppressionCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case suppressions
    }
}
