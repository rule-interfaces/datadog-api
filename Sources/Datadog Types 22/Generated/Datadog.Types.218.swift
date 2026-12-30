public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsBatchDetailsData: Hashable, Sendable, JSON.Coded {
        public var metadata: Datadog.SyntheticsCIBatchMetadata?
        public var results: [Datadog.SyntheticsBatchResult]?
        public var status: Datadog.SyntheticsBatchDetailsData.Status?

        public init(metadata: Datadog.SyntheticsCIBatchMetadata? = nil, results: [Datadog.SyntheticsBatchResult]? = nil, status: Datadog.SyntheticsBatchDetailsData.Status? = nil) {
            self.metadata = metadata
            self.results = results
            self.status = status
        }
    }
}

extension Datadog.SyntheticsBatchDetailsData.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "passed": .passed
            case "skipped": .skipped
            case "failed": .failed
            case "in_progress": .inProgress
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .passed: "passed"
        case .skipped: "skipped"
        case .failed: "failed"
        case .inProgress: "in_progress"
        case .other(let value): value
        }
    }
}

extension Datadog.SyntheticsBatchDetailsData {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case passed
        case skipped
        case failed
        case inProgress
        case other(String)
    }
}
