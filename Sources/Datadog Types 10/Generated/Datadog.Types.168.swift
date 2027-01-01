public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DdsqlTabularQueryResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var state: Datadog.DdsqlTabularQueryResponseAttributes.State
        public var columns: [Datadog.DdsqlTabularQueryColumn]?
        public var queryId: String?
        public var warnings: [String]?

        public init(state: Datadog.DdsqlTabularQueryResponseAttributes.State, columns: [Datadog.DdsqlTabularQueryColumn]? = nil, queryId: String? = nil, warnings: [String]? = nil) {
            self.state = state
            self.columns = columns
            self.queryId = queryId
            self.warnings = warnings
        }
    }
}

extension Datadog.DdsqlTabularQueryResponseAttributes.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "running": .running
            case "completed": .completed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .running: "running"
        case .completed: "completed"
        case .other(let value): value
        }
    }
}

extension Datadog.DdsqlTabularQueryResponseAttributes {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case running
        case completed
        case other(String)
    }
}
