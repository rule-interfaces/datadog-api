public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkDeploymentUpdate: Hashable, Sendable, JSON.Coded {
        public var datacenter: String?
        public var env: String?
        public var name: String?
        public var namespace: String?
        public var source: Datadog.GpuBenchmarkDeploymentUpdate.Source?
        public var tagKey: Datadog.GpuBenchmarkDeploymentUpdate.TagKey?

        public init(
            datacenter: String? = nil,
            env: String? = nil,
            name: String? = nil,
            namespace: String? = nil,
            source: Datadog.GpuBenchmarkDeploymentUpdate.Source? = nil,
            tagKey: Datadog.GpuBenchmarkDeploymentUpdate.TagKey? = nil
        ) {
            self.datacenter = datacenter
            self.env = env
            self.name = name
            self.namespace = namespace
            self.source = source
            self.tagKey = tagKey
        }
    }
}

extension Datadog.GpuBenchmarkDeploymentUpdate.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "dynamo": .dynamo
            case "vllm": .vllm
            case "sglang": .sglang
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dynamo: "dynamo"
        case .vllm: "vllm"
        case .sglang: "sglang"
        case .other(let value): value
        }
    }
}

extension Datadog.GpuBenchmarkDeploymentUpdate.TagKey {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "dynamo_graph_deployment": .dynamoGraphDeployment
            case "app": .app
            case "service": .service
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dynamoGraphDeployment: "dynamo_graph_deployment"
        case .app: "app"
        case .service: "service"
        case .other(let value): value
        }
    }
}

extension Datadog.GpuBenchmarkDeploymentUpdate {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dynamo
        case vllm
        case sglang
        case other(String)
    }
}

extension Datadog.GpuBenchmarkDeploymentUpdate {
    public enum TagKey: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dynamoGraphDeployment
        case app
        case service
        case other(String)
    }
}
