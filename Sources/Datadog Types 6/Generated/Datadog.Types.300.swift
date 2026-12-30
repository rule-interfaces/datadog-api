public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMEventProcessingScale: Hashable, Sendable, JSON.Coded {
        public var lastModifiedAt: Int64?
        public var state: Datadog.RUMEventProcessingScale.State?

        public init(lastModifiedAt: Int64? = nil, state: Datadog.RUMEventProcessingScale.State? = nil) {
            self.lastModifiedAt = lastModifiedAt
            self.state = state
        }
    }
}

extension Datadog.RUMEventProcessingScale.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALL": .all
            case "ERROR_FOCUSED_MODE": .errorFocusedMode
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "ALL"
        case .errorFocusedMode: "ERROR_FOCUSED_MODE"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension Datadog.RUMEventProcessingScale {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case errorFocusedMode
        case none
        case other(String)
    }
}
