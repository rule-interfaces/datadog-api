public import Coder
public import Datadog_Types_1
public import Datadog_Types_6
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMRecoveryRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var failedSessions: Int64
        public var processedSessions: Int64
        public var status: Datadog.RUMRecoveryRequestAttributes.Status
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var discoveryStatus: Datadog.RUMRecoveryRequestAttributes.DiscoveryStatus?
        public var errorMessage: String?
        public var estimatedCount: Int64?
        public var from: Int64?
        public var query: String?
        public var requestType: String?
        public var sessions: [Datadog.RUMRecoveredSession]?
        public var sessionsDiscovered: Int64?
        public var sessionsFailed: Int64?
        public var sessionsProcessed: Int64?
        public var slicesCompleted: Int64?
        public var slicesFailed: Int64?
        public var to: Int64?
        public var totalSessions: Int64?
        public var totalSlices: Int64?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            failedSessions: Int64,
            processedSessions: Int64,
            status: Datadog.RUMRecoveryRequestAttributes.Status,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            discoveryStatus: Datadog.RUMRecoveryRequestAttributes.DiscoveryStatus? = nil,
            errorMessage: String? = nil,
            estimatedCount: Int64? = nil,
            from: Int64? = nil,
            query: String? = nil,
            requestType: String? = nil,
            sessions: [Datadog.RUMRecoveredSession]? = nil,
            sessionsDiscovered: Int64? = nil,
            sessionsFailed: Int64? = nil,
            sessionsProcessed: Int64? = nil,
            slicesCompleted: Int64? = nil,
            slicesFailed: Int64? = nil,
            to: Int64? = nil,
            totalSessions: Int64? = nil,
            totalSlices: Int64? = nil
        ) {
            self.createdAt = createdAt
            self.failedSessions = failedSessions
            self.processedSessions = processedSessions
            self.status = status
            self.updatedAt = updatedAt
            self.discoveryStatus = discoveryStatus
            self.errorMessage = errorMessage
            self.estimatedCount = estimatedCount
            self.from = from
            self.query = query
            self.requestType = requestType
            self.sessions = sessions
            self.sessionsDiscovered = sessionsDiscovered
            self.sessionsFailed = sessionsFailed
            self.sessionsProcessed = sessionsProcessed
            self.slicesCompleted = slicesCompleted
            self.slicesFailed = slicesFailed
            self.to = to
            self.totalSessions = totalSessions
            self.totalSlices = totalSlices
        }
    }
}

extension Datadog.RUMRecoveryRequestAttributes.DiscoveryStatus {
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

extension Datadog.RUMRecoveryRequestAttributes.Status {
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

extension Datadog.RUMRecoveryRequestAttributes {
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

extension Datadog.RUMRecoveryRequestAttributes {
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
