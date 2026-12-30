public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetDataObservabilityMonitorRunStatusResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.GetDataObservabilityMonitorRunStatusResponseAttributes
        public var id: String
        public let type: Datadog.GetDataObservabilityMonitorRunStatusResponseData.TypeValue

        public init(attributes: Datadog.GetDataObservabilityMonitorRunStatusResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .monitorRun
        }

        private init(attributes: Datadog.GetDataObservabilityMonitorRunStatusResponseAttributes, id: String, type: Datadog.GetDataObservabilityMonitorRunStatusResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.GetDataObservabilityMonitorRunStatusResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GetDataObservabilityMonitorRunStatusResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case monitorRun = "monitor_run"
    }
}
