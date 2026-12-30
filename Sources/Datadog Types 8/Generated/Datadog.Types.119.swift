public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemporaryGrantRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var entityKey: String
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var justification: String
        public var quotaNamespace: String
        public var requestedByUserId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var status: Datadog.TemporaryGrantRequestAttributes.Status
        public var total: Int64
        public var decidedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var decidedByUserId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var grantState: Datadog.TemporaryGrantRequestAttributes.GrantState?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            entityKey: String,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            justification: String,
            quotaNamespace: String,
            requestedByUserId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            status: Datadog.TemporaryGrantRequestAttributes.Status,
            total: Int64,
            decidedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            decidedByUserId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            grantState: Datadog.TemporaryGrantRequestAttributes.GrantState? = nil
        ) {
            self.createdAt = createdAt
            self.entityKey = entityKey
            self.expiresAt = expiresAt
            self.justification = justification
            self.quotaNamespace = quotaNamespace
            self.requestedByUserId = requestedByUserId
            self.status = status
            self.total = total
            self.decidedAt = decidedAt
            self.decidedByUserId = decidedByUserId
            self.grantState = grantState
        }
    }
}

extension Datadog.TemporaryGrantRequestAttributes.GrantState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "expired": .expired
            case "revoked": .revoked
            case "replaced": .replaced
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .expired: "expired"
        case .revoked: "revoked"
        case .replaced: "replaced"
        case .other(let value): value
        }
    }
}

extension Datadog.TemporaryGrantRequestAttributes.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "approved": .approved
            case "denied": .denied
            case "cancelled": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .approved: "approved"
        case .denied: "denied"
        case .cancelled: "cancelled"
        case .other(let value): value
        }
    }
}

extension Datadog.TemporaryGrantRequestAttributes {
    public enum GrantState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case expired
        case revoked
        case replaced
        case other(String)
    }
}

extension Datadog.TemporaryGrantRequestAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case approved
        case denied
        case cancelled
        case other(String)
    }
}
