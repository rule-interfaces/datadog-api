import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringSignalUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityMonitoringSignalUpdateAttributes
        @Absent(Datadog.SecurityMonitoringSignalUpdateData.TypeValue.signalMetadata)
        public let type: Datadog.SecurityMonitoringSignalUpdateData.TypeValue

        public init(attributes: Datadog.SecurityMonitoringSignalUpdateAttributes) {
            self.attributes = attributes
            self.type = .signalMetadata
        }

        private init(attributes: Datadog.SecurityMonitoringSignalUpdateAttributes, type: Datadog.SecurityMonitoringSignalUpdateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.SecurityMonitoringSignalUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityMonitoringSignalUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signalMetadata = "signal_metadata"
    }
}
