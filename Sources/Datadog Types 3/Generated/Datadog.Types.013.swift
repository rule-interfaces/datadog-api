public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GCPMonitoredResourceConfig: Hashable, Sendable, JSON.Coded {
        public var filters: [String]?
        public var type: Datadog.GCPMonitoredResourceConfig.TypeValue?

        public init(filters: [String]? = nil, type: Datadog.GCPMonitoredResourceConfig.TypeValue? = nil) {
            self.filters = filters
            self.type = type
        }
    }
}

extension Datadog.GCPMonitoredResourceConfig.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cloud_function": .cloudFunction
            case "cloud_run_job": .cloudRunJob
            case "cloud_run_revision": .cloudRunRevision
            case "cloud_run_worker_pool": .cloudRunWorkerPool
            case "gce_instance": .gceInstance
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cloudFunction: "cloud_function"
        case .cloudRunJob: "cloud_run_job"
        case .cloudRunRevision: "cloud_run_revision"
        case .cloudRunWorkerPool: "cloud_run_worker_pool"
        case .gceInstance: "gce_instance"
        case .other(let value): value
        }
    }
}

extension Datadog.GCPMonitoredResourceConfig {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cloudFunction
        case cloudRunJob
        case cloudRunRevision
        case cloudRunWorkerPool
        case gceInstance
        case other(String)
    }
}
