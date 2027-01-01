public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutcomesBatchRequestItem: Hashable, Sendable, JSON.Coded {
        public var ruleId: String
        public var serviceName: String
        public var state: Datadog.OutcomesBatchRequestItem.State
        public var remarks: String?

        public init(ruleId: String, serviceName: String, state: Datadog.OutcomesBatchRequestItem.State, remarks: String? = nil) {
            self.ruleId = ruleId
            self.serviceName = serviceName
            self.state = state
            self.remarks = remarks
        }
    }
}

extension Datadog.OutcomesBatchRequestItem.State {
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

extension Datadog.OutcomesBatchRequestItem {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pass
        case fail
        case skip
        case other(String)
    }
}
