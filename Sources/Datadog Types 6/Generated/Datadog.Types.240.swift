public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMArchiveSessionRecoveryStatus: Hashable, Sendable, JSON.Coded {
        public var status: Datadog.RUMArchiveSessionRecoveryStatus.Status
        public var recoveredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var requestId: String?

        public init(status: Datadog.RUMArchiveSessionRecoveryStatus.Status, recoveredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, requestId: String? = nil) {
            self.status = status
            self.recoveredAt = recoveredAt
            self.requestId = requestId
        }
    }
}

extension Datadog.RUMArchiveSessionRecoveryStatus.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AVAILABLE": .available
            case "PENDING": .pending
            case "PROCESSING": .processing
            case "RECOVERED": .recovered
            case "FAILED": .failed
            case "RETAINED": .retained
            case "EXPIRED": .expired
            case "CANCELLED": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .available: "AVAILABLE"
        case .pending: "PENDING"
        case .processing: "PROCESSING"
        case .recovered: "RECOVERED"
        case .failed: "FAILED"
        case .retained: "RETAINED"
        case .expired: "EXPIRED"
        case .cancelled: "CANCELLED"
        case .other(let value): value
        }
    }
}

extension Datadog.RUMArchiveSessionRecoveryStatus {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case available
        case pending
        case processing
        case recovered
        case failed
        case retained
        case expired
        case cancelled
        case other(String)
    }
}
