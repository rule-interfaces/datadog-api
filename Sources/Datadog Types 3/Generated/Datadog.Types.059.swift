public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetDataObservabilityMonitorRunStatusResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var status: Datadog.GetDataObservabilityMonitorRunStatusResponseAttributes.Status
        public var errorMessage: String?

        public init(status: Datadog.GetDataObservabilityMonitorRunStatusResponseAttributes.Status, errorMessage: String? = nil) {
            self.status = status
            self.errorMessage = errorMessage
        }
    }
}

extension Datadog.GetDataObservabilityMonitorRunStatusResponseAttributes.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "ok": .ok
            case "warn": .warn
            case "alert": .alert
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .ok: "ok"
        case .warn: "warn"
        case .alert: "alert"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension Datadog.GetDataObservabilityMonitorRunStatusResponseAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case ok
        case warn
        case alert
        case error
        case other(String)
    }
}
