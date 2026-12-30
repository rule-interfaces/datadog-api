import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringSignal: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.SecurityMonitoringSignal.TypeValue.signal)
        public let type: Datadog.SecurityMonitoringSignal.TypeValue
        public var attributes: Datadog.SecurityMonitoringSignalAttributes?
        public var id: String?

        public init(attributes: Datadog.SecurityMonitoringSignalAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .signal
        }

        private init(type: Datadog.SecurityMonitoringSignal.TypeValue, attributes: Datadog.SecurityMonitoringSignalAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.SecurityMonitoringSignal.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityMonitoringSignal {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signal
    }
}
