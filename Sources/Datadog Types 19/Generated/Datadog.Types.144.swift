import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringSuppression: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.SecurityMonitoringSuppression.TypeValue.suppressions)
        public let type: Datadog.SecurityMonitoringSuppression.TypeValue
        public var attributes: Datadog.SecurityMonitoringSuppressionAttributes?
        public var id: String?

        public init(attributes: Datadog.SecurityMonitoringSuppressionAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .suppressions
        }

        private init(type: Datadog.SecurityMonitoringSuppression.TypeValue, attributes: Datadog.SecurityMonitoringSuppressionAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.SecurityMonitoringSuppression.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityMonitoringSuppression {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case suppressions
    }
}
