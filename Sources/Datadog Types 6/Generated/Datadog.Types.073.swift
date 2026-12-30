public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OwnershipFeedbackRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var action: Datadog.OwnershipFeedbackRequestAttributes.Action
        public var inferenceChecksum: String
        public var correctedOwnerHandle: String?
        public var correctedOwnerType: String?
        public var reason: String?

        public init(
            action: Datadog.OwnershipFeedbackRequestAttributes.Action,
            inferenceChecksum: String,
            correctedOwnerHandle: String? = nil,
            correctedOwnerType: String? = nil,
            reason: String? = nil
        ) {
            self.action = action
            self.inferenceChecksum = inferenceChecksum
            self.correctedOwnerHandle = correctedOwnerHandle
            self.correctedOwnerType = correctedOwnerType
            self.reason = reason
        }
    }
}

extension Datadog.OwnershipFeedbackRequestAttributes.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "confirm": .confirm
            case "reject": .reject
            case "correct": .correct
            case "persist": .persist
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .confirm: "confirm"
        case .reject: "reject"
        case .correct: "correct"
        case .persist: "persist"
        case .other(let value): value
        }
    }
}

extension Datadog.OwnershipFeedbackRequestAttributes {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case confirm
        case reject
        case correct
        case persist
        case other(String)
    }
}
