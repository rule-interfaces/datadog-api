public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct AnalysisEdit: Hashable, Sendable, JSON.Coded {
        public var editType: Datadog.AnalysisEdit.EditType
        public var end: Datadog.AnalysisPosition
        public var start: Datadog.AnalysisPosition
        public var content: String?

        public init(editType: Datadog.AnalysisEdit.EditType, end: Datadog.AnalysisPosition, start: Datadog.AnalysisPosition, content: String? = nil) {
            self.editType = editType
            self.end = end
            self.start = start
            self.content = content
        }
    }
}

extension Datadog.AnalysisEdit.EditType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ADD": .add
            case "UPDATE": .update
            case "REMOVE": .remove
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .add: "ADD"
        case .update: "UPDATE"
        case .remove: "REMOVE"
        case .other(let value): value
        }
    }
}

extension Datadog.AnalysisEdit {
    public enum EditType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case add
        case update
        case remove
        case other(String)
    }
}
