public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkDatasetCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var format: Datadog.GpuBenchmarkDatasetCreateAttributes.Format
        public var name: String
        public var hasTimestamps: Bool?
        public var location: Datadog.GpuBenchmarkLocation?
        public var volume: Datadog.GpuBenchmarkDatasetVolume?

        public init(
            format: Datadog.GpuBenchmarkDatasetCreateAttributes.Format,
            name: String,
            hasTimestamps: Bool? = nil,
            location: Datadog.GpuBenchmarkLocation? = nil,
            volume: Datadog.GpuBenchmarkDatasetVolume? = nil
        ) {
            self.format = format
            self.name = name
            self.hasTimestamps = hasTimestamps
            self.location = location
            self.volume = volume
        }
    }
}

extension Datadog.GpuBenchmarkDatasetCreateAttributes.Format {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "mooncake_trace": .mooncakeTrace
            case "weka_trace": .wekaTrace
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mooncakeTrace: "mooncake_trace"
        case .wekaTrace: "weka_trace"
        case .other(let value): value
        }
    }
}

extension Datadog.GpuBenchmarkDatasetCreateAttributes {
    public enum Format: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mooncakeTrace
        case wekaTrace
        case other(String)
    }
}
