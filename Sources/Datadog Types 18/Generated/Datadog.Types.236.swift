public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineNewRelicDestination: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var inputs: [String]
        public var region: Datadog.ObservabilityPipelineNewRelicDestination.Region
        public let type: Datadog.ObservabilityPipelineNewRelicDestination.TypeValue
        public var accountIdKey: String?
        public var buffer: Datadog.ObservabilityPipelineBufferOptions?
        public var licenseKeyKey: String?

        public init(
            id: String,
            inputs: [String],
            region: Datadog.ObservabilityPipelineNewRelicDestination.Region,
            accountIdKey: String? = nil,
            buffer: Datadog.ObservabilityPipelineBufferOptions? = nil,
            licenseKeyKey: String? = nil
        ) {
            self.id = id
            self.inputs = inputs
            self.region = region
            self.accountIdKey = accountIdKey
            self.buffer = buffer
            self.licenseKeyKey = licenseKeyKey
            self.type = .newRelic
        }

        private init(
            id: String,
            inputs: [String],
            region: Datadog.ObservabilityPipelineNewRelicDestination.Region,
            type: Datadog.ObservabilityPipelineNewRelicDestination.TypeValue,
            accountIdKey: String?,
            buffer: Datadog.ObservabilityPipelineBufferOptions?,
            licenseKeyKey: String?
        ) {
            self.id = id
            self.inputs = inputs
            self.region = region
            self.type = type
            self.accountIdKey = accountIdKey
            self.buffer = buffer
            self.licenseKeyKey = licenseKeyKey
        }
    }
}

extension Datadog.ObservabilityPipelineNewRelicDestination.Region {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "us": .us
            case "eu": .eu
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .us: "us"
        case .eu: "eu"
        case .other(let value): value
        }
    }
}

extension Datadog.ObservabilityPipelineNewRelicDestination.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineNewRelicDestination {
    public enum Region: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case us
        case eu
        case other(String)
    }
}

extension Datadog.ObservabilityPipelineNewRelicDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case newRelic = "new_relic"
    }
}
