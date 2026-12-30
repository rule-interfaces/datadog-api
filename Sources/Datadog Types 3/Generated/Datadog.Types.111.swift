public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkDatasetPartAttributes: Hashable, Sendable, JSON.Coded {
        public var datasetId: String
        public var encoding: Datadog.GpuBenchmarkDatasetPartAttributes.Encoding
        public var hasTimestamps: Bool
        public var part: Int64
        public var recordCount: Int64
        public var sizeBytes: Int64

        public init(datasetId: String, encoding: Datadog.GpuBenchmarkDatasetPartAttributes.Encoding, hasTimestamps: Bool, part: Int64, recordCount: Int64, sizeBytes: Int64) {
            self.datasetId = datasetId
            self.encoding = encoding
            self.hasTimestamps = hasTimestamps
            self.part = part
            self.recordCount = recordCount
            self.sizeBytes = sizeBytes
        }
    }
}

extension Datadog.GpuBenchmarkDatasetPartAttributes.Encoding {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "gzip": .gzip
            case "identity": .identity
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gzip: "gzip"
        case .identity: "identity"
        case .other(let value): value
        }
    }
}

extension Datadog.GpuBenchmarkDatasetPartAttributes {
    public enum Encoding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gzip
        case identity
        case other(String)
    }
}
