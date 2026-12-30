public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateFlakyTestsRequestTest: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var newState: Datadog.UpdateFlakyTestsRequestTest.NewState

        public init(id: String, newState: Datadog.UpdateFlakyTestsRequestTest.NewState) {
            self.id = id
            self.newState = newState
        }
    }
}

extension Datadog.UpdateFlakyTestsRequestTest.NewState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "quarantined": .quarantined
            case "disabled": .disabled
            case "fixed": .fixed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .quarantined: "quarantined"
        case .disabled: "disabled"
        case .fixed: "fixed"
        case .other(let value): value
        }
    }
}

extension Datadog.UpdateFlakyTestsRequestTest {
    public enum NewState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case quarantined
        case disabled
        case fixed
        case other(String)
    }
}
