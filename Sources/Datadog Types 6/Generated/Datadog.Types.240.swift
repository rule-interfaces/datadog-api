public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMRecoveredSession: Hashable, Sendable, JSON.Coded {
        public var applicationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var eventsRecovered: Int64
        public var sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var status: Datadog.RUMRecoveredSession.Status
        public var errorMessage: String?

        public init(
            applicationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            eventsRecovered: Int64,
            sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            status: Datadog.RUMRecoveredSession.Status,
            errorMessage: String? = nil
        ) {
            self.applicationId = applicationId
            self.eventsRecovered = eventsRecovered
            self.sessionId = sessionId
            self.status = status
            self.errorMessage = errorMessage
        }
    }
}

extension Datadog.RUMRecoveredSession.Status {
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

extension Datadog.RUMRecoveredSession {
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
