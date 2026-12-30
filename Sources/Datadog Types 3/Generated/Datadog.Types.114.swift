public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkDeployment: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var source: Datadog.GpuBenchmarkDeployment.Source
        public var tagKey: Datadog.GpuBenchmarkDeployment.TagKey
        public var datacenter: String?
        public var env: String?
        public var namespace: String?

        public init(
            name: String,
            source: Datadog.GpuBenchmarkDeployment.Source,
            tagKey: Datadog.GpuBenchmarkDeployment.TagKey,
            datacenter: String? = nil,
            env: String? = nil,
            namespace: String? = nil
        ) {
            self.name = name
            self.source = source
            self.tagKey = tagKey
            self.datacenter = datacenter
            self.env = env
            self.namespace = namespace
        }
    }
}

extension Datadog.GpuBenchmarkDeployment.Source {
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

extension Datadog.GpuBenchmarkDeployment.TagKey {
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

extension Datadog.GpuBenchmarkDeployment {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dynamo
        case vllm
        case sglang
        case other(String)
    }
}

extension Datadog.GpuBenchmarkDeployment {
    public enum TagKey: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dynamoGraphDeployment
        case app
        case service
        case other(String)
    }
}
