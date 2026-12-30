public import Coder
public import Datadog_Types_1
public import Datadog_Types_3
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkDatasetAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdBy: String
        public var format: Datadog.GpuBenchmarkDatasetAttributes.Format
        public var hasTimestamps: Bool
        public var name: String
        public var recordCount: Int64
        public var sizeBytes: Int64
        public var status: Datadog.GpuBenchmarkDatasetAttributes.Status
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var location: Datadog.GpuBenchmarkLocation?
        public var partCount: Int64?
        public var volume: Datadog.GpuBenchmarkDatasetVolume?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdBy: String,
            format: Datadog.GpuBenchmarkDatasetAttributes.Format,
            hasTimestamps: Bool,
            name: String,
            recordCount: Int64,
            sizeBytes: Int64,
            status: Datadog.GpuBenchmarkDatasetAttributes.Status,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            location: Datadog.GpuBenchmarkLocation? = nil,
            partCount: Int64? = nil,
            volume: Datadog.GpuBenchmarkDatasetVolume? = nil
        ) {
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.format = format
            self.hasTimestamps = hasTimestamps
            self.name = name
            self.recordCount = recordCount
            self.sizeBytes = sizeBytes
            self.status = status
            self.updatedAt = updatedAt
            self.completedAt = completedAt
            self.location = location
            self.partCount = partCount
            self.volume = volume
        }
    }
}

extension Datadog.GpuBenchmarkDatasetAttributes.Format {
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

extension Datadog.GpuBenchmarkDatasetAttributes.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "uploading": .uploading
            case "ready": .ready
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .uploading: "uploading"
        case .ready: "ready"
        case .other(let value): value
        }
    }
}

extension Datadog.GpuBenchmarkDatasetAttributes {
    public enum Format: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mooncakeTrace
        case wekaTrace
        case other(String)
    }
}

extension Datadog.GpuBenchmarkDatasetAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case uploading
        case ready
        case other(String)
    }
}
