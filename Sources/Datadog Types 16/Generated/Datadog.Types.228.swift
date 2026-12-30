public import Coder
public import Datadog_Types_1
public import Datadog_Types_11
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.EventAttributes?
        public var host: String?
        public var message: String?
        public var service: String?
        public var status: Datadog.EventResponseAttributes.Status?
        public var tags: [String]?
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        @inline(never)
        public init(
            attributes: Datadog.EventAttributes? = nil,
            host: String? = nil,
            message: String? = nil,
            service: String? = nil,
            status: Datadog.EventResponseAttributes.Status? = nil,
            tags: [String]? = nil,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.attributes = attributes
            self.host = host
            self.message = message
            self.service = service
            self.status = status
            self.tags = tags
            self.timestamp = timestamp
        }
    }
}

extension Datadog.EventResponseAttributes.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "failure": .failure
            case "error": .error
            case "warn": .warn
            case "warning": .warning
            case "ok": .ok
            case "info": .info
            case "success": .success
            case "user_update": .userUpdate
            case "recommendation": .recommendation
            case "snapshot": .snapshot
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .failure: "failure"
        case .error: "error"
        case .warn: "warn"
        case .warning: "warning"
        case .ok: "ok"
        case .info: "info"
        case .success: "success"
        case .userUpdate: "user_update"
        case .recommendation: "recommendation"
        case .snapshot: "snapshot"
        case .other(let value): value
        }
    }
}

extension Datadog.EventResponseAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case failure
        case error
        case warn
        case warning
        case ok
        case info
        case success
        case userUpdate
        case recommendation
        case snapshot
        case other(String)
    }
}
