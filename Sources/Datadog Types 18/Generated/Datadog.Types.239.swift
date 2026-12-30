public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineSentinelOneDestination: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var inputs: [String]
        public var region: Datadog.ObservabilityPipelineSentinelOneDestination.Region
        public let type: Datadog.ObservabilityPipelineSentinelOneDestination.TypeValue
        public var buffer: Datadog.ObservabilityPipelineBufferOptions?
        public var tokenKey: String?

        public init(
            id: String,
            inputs: [String],
            region: Datadog.ObservabilityPipelineSentinelOneDestination.Region,
            buffer: Datadog.ObservabilityPipelineBufferOptions? = nil,
            tokenKey: String? = nil
        ) {
            self.id = id
            self.inputs = inputs
            self.region = region
            self.buffer = buffer
            self.tokenKey = tokenKey
            self.type = .sentinelOne
        }

        private init(
            id: String,
            inputs: [String],
            region: Datadog.ObservabilityPipelineSentinelOneDestination.Region,
            type: Datadog.ObservabilityPipelineSentinelOneDestination.TypeValue,
            buffer: Datadog.ObservabilityPipelineBufferOptions?,
            tokenKey: String?
        ) {
            self.id = id
            self.inputs = inputs
            self.region = region
            self.type = type
            self.buffer = buffer
            self.tokenKey = tokenKey
        }
    }
}

extension Datadog.ObservabilityPipelineSentinelOneDestination.Region {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "us": .us
            case "eu": .eu
            case "ca": .ca
            case "data_set_us": .dataSetUs
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .us: "us"
        case .eu: "eu"
        case .ca: "ca"
        case .dataSetUs: "data_set_us"
        case .other(let value): value
        }
    }
}

extension Datadog.ObservabilityPipelineSentinelOneDestination.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineSentinelOneDestination {
    public enum Region: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case us
        case eu
        case ca
        case dataSetUs
        case other(String)
    }
}

extension Datadog.ObservabilityPipelineSentinelOneDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sentinelOne = "sentinel_one"
    }
}
