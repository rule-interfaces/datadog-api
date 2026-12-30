import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduleTrigger: Hashable, Sendable, JSON.Coded {
        @Named("rruleExpression")
        public var rruleExpression: String
        @Named("overlapBehavior")
        public var overlapBehavior: Datadog.ScheduleTrigger.OverlapBehavior?

        public init(rruleExpression: String, overlapBehavior: Datadog.ScheduleTrigger.OverlapBehavior? = nil) {
            self.rruleExpression = rruleExpression
            self.overlapBehavior = overlapBehavior
        }
    }
}

extension Datadog.ScheduleTrigger.OverlapBehavior {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EXCLUSIVE_RUN": .exclusiveRun
            case "OVERLAP_ALLOWED": .overlapAllowed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .exclusiveRun: "EXCLUSIVE_RUN"
        case .overlapAllowed: "OVERLAP_ALLOWED"
        case .other(let value): value
        }
    }
}

extension Datadog.ScheduleTrigger {
    public enum OverlapBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exclusiveRun
        case overlapAllowed
        case other(String)
    }
}
