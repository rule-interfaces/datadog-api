public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IoCTriageWriteRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var indicator: String
        public var triageState: Datadog.IoCTriageWriteRequestAttributes.TriageState

        public init(indicator: String, triageState: Datadog.IoCTriageWriteRequestAttributes.TriageState) {
            self.indicator = indicator
            self.triageState = triageState
        }
    }
}

extension Datadog.IoCTriageWriteRequestAttributes.TriageState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "not_reviewed": .notReviewed
            case "reviewed": .reviewed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notReviewed: "not_reviewed"
        case .reviewed: "reviewed"
        case .other(let value): value
        }
    }
}

extension Datadog.IoCTriageWriteRequestAttributes {
    public enum TriageState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notReviewed
        case reviewed
        case other(String)
    }
}
