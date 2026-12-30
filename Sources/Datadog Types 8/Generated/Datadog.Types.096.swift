public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateOutcomesAsyncRequestItem: Hashable, Sendable, JSON.Coded {
        public var entityReference: String
        public var ruleId: String
        public var state: Datadog.UpdateOutcomesAsyncRequestItem.State
        public var remarks: String?

        public init(entityReference: String, ruleId: String, state: Datadog.UpdateOutcomesAsyncRequestItem.State, remarks: String? = nil) {
            self.entityReference = entityReference
            self.ruleId = ruleId
            self.state = state
            self.remarks = remarks
        }
    }
}

extension Datadog.UpdateOutcomesAsyncRequestItem.State {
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

extension Datadog.UpdateOutcomesAsyncRequestItem {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pass
        case fail
        case skip
        case other(String)
    }
}
