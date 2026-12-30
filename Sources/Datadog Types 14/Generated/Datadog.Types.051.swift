import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringSignalStateUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityMonitoringSignalStateUpdateAttributes
        @Absent(Datadog.SecurityMonitoringSignalStateUpdateData.TypeValue.signalMetadata)
        public let type: Datadog.SecurityMonitoringSignalStateUpdateData.TypeValue
        public var id: JSON?

        public init(attributes: Datadog.SecurityMonitoringSignalStateUpdateAttributes, id: JSON? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .signalMetadata
        }

        private init(attributes: Datadog.SecurityMonitoringSignalStateUpdateAttributes, type: Datadog.SecurityMonitoringSignalStateUpdateData.TypeValue, id: JSON?) {
            self.attributes = attributes
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.SecurityMonitoringSignalStateUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityMonitoringSignalStateUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signalMetadata = "signal_metadata"
    }
}
