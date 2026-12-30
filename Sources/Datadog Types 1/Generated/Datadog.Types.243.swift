public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayProviderStatus: Hashable, Sendable, JSON.Coded {
        public var state: Datadog.AiGatewayProviderStatus.State
        public var checkedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endpoint: String?
        public var fix: String?
        public var httpStatus: Int64?
        public var label: String?
        public var lastOkAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var message: String?
        public var reason: String?

        public init(
            state: Datadog.AiGatewayProviderStatus.State,
            checkedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endpoint: String? = nil,
            fix: String? = nil,
            httpStatus: Int64? = nil,
            label: String? = nil,
            lastOkAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            message: String? = nil,
            reason: String? = nil
        ) {
            self.state = state
            self.checkedAt = checkedAt
            self.endpoint = endpoint
            self.fix = fix
            self.httpStatus = httpStatus
            self.label = label
            self.lastOkAt = lastOkAt
            self.message = message
            self.reason = reason
        }
    }
}

extension Datadog.AiGatewayProviderStatus.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ok": .ok
            case "invalid": .invalid
            case "checking": .checking
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ok: "ok"
        case .invalid: "invalid"
        case .checking: "checking"
        case .other(let value): value
        }
    }
}

extension Datadog.AiGatewayProviderStatus {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ok
        case invalid
        case checking
        case other(String)
    }
}
