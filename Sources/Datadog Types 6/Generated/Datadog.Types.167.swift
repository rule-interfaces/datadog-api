public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutcomesBatchResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var remarks: String?
        public var serviceName: String?
        public var state: Datadog.OutcomesBatchResponseAttributes.State?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            remarks: String? = nil,
            serviceName: String? = nil,
            state: Datadog.OutcomesBatchResponseAttributes.State? = nil
        ) {
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
            self.remarks = remarks
            self.serviceName = serviceName
            self.state = state
        }
    }
}

extension Datadog.OutcomesBatchResponseAttributes.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pass": .pass
            case "fail": .fail
            case "skip": .skip
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pass: "pass"
        case .fail: "fail"
        case .skip: "skip"
        case .other(let value): value
        }
    }
}

extension Datadog.OutcomesBatchResponseAttributes {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pass
        case fail
        case skip
        case other(String)
    }
}
