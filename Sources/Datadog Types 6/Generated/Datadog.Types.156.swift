public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMRecoveryBatchListAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var discoveryStatus: Datadog.RUMRecoveryBatchListAttributes.DiscoveryStatus
        public var from: Int64
        public var query: String
        public var sessionsDiscovered: Int64
        public var sessionsFailed: Int64
        public var sessionsProcessed: Int64
        public var slicesCompleted: Int64
        public var slicesFailed: Int64
        public var status: Datadog.RUMRecoveryBatchListAttributes.Status
        public var to: Int64
        public var totalSlices: Int64
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var estimatedCount: Int64?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            discoveryStatus: Datadog.RUMRecoveryBatchListAttributes.DiscoveryStatus,
            from: Int64,
            query: String,
            sessionsDiscovered: Int64,
            sessionsFailed: Int64,
            sessionsProcessed: Int64,
            slicesCompleted: Int64,
            slicesFailed: Int64,
            status: Datadog.RUMRecoveryBatchListAttributes.Status,
            to: Int64,
            totalSlices: Int64,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            estimatedCount: Int64? = nil
        ) {
            self.createdAt = createdAt
            self.discoveryStatus = discoveryStatus
            self.from = from
            self.query = query
            self.sessionsDiscovered = sessionsDiscovered
            self.sessionsFailed = sessionsFailed
            self.sessionsProcessed = sessionsProcessed
            self.slicesCompleted = slicesCompleted
            self.slicesFailed = slicesFailed
            self.status = status
            self.to = to
            self.totalSlices = totalSlices
            self.updatedAt = updatedAt
            self.estimatedCount = estimatedCount
        }
    }
}

extension Datadog.RUMRecoveryBatchListAttributes.DiscoveryStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "QUEUED": .queued
            case "PENDING": .pending
            case "SLICING": .slicing
            case "DISCOVERED": .discovered
            case "PROCESSING": .processing
            case "COMPLETED": .completed
            case "FAILED": .failed
            case "CANCELLED": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .queued: "QUEUED"
        case .pending: "PENDING"
        case .slicing: "SLICING"
        case .discovered: "DISCOVERED"
        case .processing: "PROCESSING"
        case .completed: "COMPLETED"
        case .failed: "FAILED"
        case .cancelled: "CANCELLED"
        case .other(let value): value
        }
    }
}

extension Datadog.RUMRecoveryBatchListAttributes.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
            case "PROCESSING": .processing
            case "COMPLETED": .completed
            case "FAILED": .failed
            case "CANCELLED": .cancelled
            case "EXPIRED": .expired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "PENDING"
        case .processing: "PROCESSING"
        case .completed: "COMPLETED"
        case .failed: "FAILED"
        case .cancelled: "CANCELLED"
        case .expired: "EXPIRED"
        case .other(let value): value
        }
    }
}

extension Datadog.RUMRecoveryBatchListAttributes {
    public enum DiscoveryStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case queued
        case pending
        case slicing
        case discovered
        case processing
        case completed
        case failed
        case cancelled
        case other(String)
    }
}

extension Datadog.RUMRecoveryBatchListAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case processing
        case completed
        case failed
        case cancelled
        case expired
        case other(String)
    }
}
