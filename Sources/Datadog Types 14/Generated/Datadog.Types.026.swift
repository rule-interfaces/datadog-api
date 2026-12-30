public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringSuppressionUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityMonitoringSuppressionUpdateAttributes
        public let type: Datadog.SecurityMonitoringSuppressionUpdateData.TypeValue

        public init(attributes: Datadog.SecurityMonitoringSuppressionUpdateAttributes) {
            self.attributes = attributes
            self.type = .suppressions
        }

        private init(attributes: Datadog.SecurityMonitoringSuppressionUpdateAttributes, type: Datadog.SecurityMonitoringSuppressionUpdateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.SecurityMonitoringSuppressionUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityMonitoringSuppressionUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case suppressions
    }
}
