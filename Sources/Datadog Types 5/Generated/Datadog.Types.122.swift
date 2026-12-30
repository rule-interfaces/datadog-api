public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotebookMetadata: Hashable, Sendable, JSON.Coded {
        public var isTemplate: Bool?
        public var takeSnapshots: Bool?
        public var type: Datadog.NotebookMetadata.TypeValue?

        public init(isTemplate: Bool? = nil, takeSnapshots: Bool? = nil, type: Datadog.NotebookMetadata.TypeValue? = nil) {
            self.isTemplate = isTemplate
            self.takeSnapshots = takeSnapshots
            self.type = type
        }
    }
}

extension Datadog.NotebookMetadata.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "postmortem": .postmortem
            case "runbook": .runbook
            case "investigation": .investigation
            case "documentation": .documentation
            case "report": .report
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .postmortem: "postmortem"
        case .runbook: "runbook"
        case .investigation: "investigation"
        case .documentation: "documentation"
        case .report: "report"
        case .other(let value): value
        }
    }
}

extension Datadog.NotebookMetadata {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case postmortem
        case runbook
        case investigation
        case documentation
        case report
        case other(String)
    }
}
