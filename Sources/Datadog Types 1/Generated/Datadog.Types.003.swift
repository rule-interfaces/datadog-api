public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseInvestigationNotebookCreateData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.CaseInvestigationNotebookCreateData.TypeValue

        public init() {
            self.type = .notebook
        }

        private init(type: Datadog.CaseInvestigationNotebookCreateData.TypeValue) {
            self.type = type
        }
    }
}

extension Datadog.CaseInvestigationNotebookCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CaseInvestigationNotebookCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case notebook
    }
}
