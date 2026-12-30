public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkWorkloadDataset: Hashable, Sendable, JSON.Coded {
        public var datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String?
        public var replay: Datadog.GpuBenchmarkWorkloadDataset.Replay?

        public init(datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, name: String? = nil, replay: Datadog.GpuBenchmarkWorkloadDataset.Replay? = nil) {
            self.datasetId = datasetId
            self.name = name
            self.replay = replay
        }
    }
}

extension Datadog.GpuBenchmarkWorkloadDataset.Replay {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "concurrency": .concurrency
            case "timestamps": .timestamps
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .concurrency: "concurrency"
        case .timestamps: "timestamps"
        case .other(let value): value
        }
    }
}

extension Datadog.GpuBenchmarkWorkloadDataset {
    public enum Replay: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case concurrency
        case timestamps
        case other(String)
    }
}
