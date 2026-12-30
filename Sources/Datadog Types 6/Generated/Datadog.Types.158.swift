public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMRecoveryCreateResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var failedSessions: Int64
        public var processedSessions: Int64
        public var status: Datadog.RUMRecoveryCreateResponseAttributes.Status
        public var discoveryStatus: Datadog.RUMRecoveryCreateResponseAttributes.DiscoveryStatus?
        public var estimatedCount: Int64?
        public var totalSessions: Int64?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            failedSessions: Int64,
            processedSessions: Int64,
            status: Datadog.RUMRecoveryCreateResponseAttributes.Status,
            discoveryStatus: Datadog.RUMRecoveryCreateResponseAttributes.DiscoveryStatus? = nil,
            estimatedCount: Int64? = nil,
            totalSessions: Int64? = nil
        ) {
            self.createdAt = createdAt
            self.failedSessions = failedSessions
            self.processedSessions = processedSessions
            self.status = status
            self.discoveryStatus = discoveryStatus
            self.estimatedCount = estimatedCount
            self.totalSessions = totalSessions
        }
    }
}

extension Datadog.RUMRecoveryCreateResponseAttributes.DiscoveryStatus {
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

extension Datadog.RUMRecoveryCreateResponseAttributes.Status {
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

extension Datadog.RUMRecoveryCreateResponseAttributes {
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

extension Datadog.RUMRecoveryCreateResponseAttributes {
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
