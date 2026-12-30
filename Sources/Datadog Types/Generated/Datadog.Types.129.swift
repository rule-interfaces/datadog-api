import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_21
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotebookCreateDataAttributes: Hashable, Sendable, JSON.Coded {
        public var cells: [Datadog.NotebookCellCreateRequest]
        public var name: String
        @Absent(Datadog.NotebookCreateDataAttributes.Status.published)
        public let status: Datadog.NotebookCreateDataAttributes.Status
        public var time: Datadog.NotebookGlobalTime
        public var metadata: Datadog.NotebookMetadata?
        public var templateVariables: [Datadog.NotebookTemplateVariable]?

        public init(
            cells: [Datadog.NotebookCellCreateRequest],
            name: String,
            time: Datadog.NotebookGlobalTime,
            metadata: Datadog.NotebookMetadata? = nil,
            templateVariables: [Datadog.NotebookTemplateVariable]? = nil
        ) {
            self.cells = cells
            self.name = name
            self.time = time
            self.metadata = metadata
            self.templateVariables = templateVariables
            self.status = .published
        }

        private init(
            cells: [Datadog.NotebookCellCreateRequest],
            name: String,
            status: Datadog.NotebookCreateDataAttributes.Status,
            time: Datadog.NotebookGlobalTime,
            metadata: Datadog.NotebookMetadata?,
            templateVariables: [Datadog.NotebookTemplateVariable]?
        ) {
            self.cells = cells
            self.name = name
            self.status = status
            self.time = time
            self.metadata = metadata
            self.templateVariables = templateVariables
        }
    }
}

extension Datadog.NotebookCreateDataAttributes.Status {
    public var description: String { rawValue }
}

extension Datadog.NotebookCreateDataAttributes {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case published
    }
}
