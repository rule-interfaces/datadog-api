public import Coder
import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_21
public import Datadog_Types_5
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotebooksResponseDataAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Absent(Datadog.NotebooksResponseDataAttributes.Status.published)
        public let status: Datadog.NotebooksResponseDataAttributes.Status
        public var author: Datadog.NotebookAuthor?
        public var cells: [Datadog.NotebookCellResponse]?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var metadata: Datadog.NotebookMetadata?
        public var modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var templateVariables: [Datadog.NotebookTemplateVariable]?
        public var time: Datadog.NotebookGlobalTime?

        public init(
            name: String,
            author: Datadog.NotebookAuthor? = nil,
            cells: [Datadog.NotebookCellResponse]? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            metadata: Datadog.NotebookMetadata? = nil,
            modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            templateVariables: [Datadog.NotebookTemplateVariable]? = nil,
            time: Datadog.NotebookGlobalTime? = nil
        ) {
            self.name = name
            self.author = author
            self.cells = cells
            self.created = created
            self.metadata = metadata
            self.modified = modified
            self.templateVariables = templateVariables
            self.time = time
            self.status = .published
        }

        private init(
            name: String,
            status: Datadog.NotebooksResponseDataAttributes.Status,
            author: Datadog.NotebookAuthor?,
            cells: [Datadog.NotebookCellResponse]?,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            metadata: Datadog.NotebookMetadata?,
            modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            templateVariables: [Datadog.NotebookTemplateVariable]?,
            time: Datadog.NotebookGlobalTime?
        ) {
            self.name = name
            self.status = status
            self.author = author
            self.cells = cells
            self.created = created
            self.metadata = metadata
            self.modified = modified
            self.templateVariables = templateVariables
            self.time = time
        }
    }
}

extension Datadog.NotebooksResponseDataAttributes.Status {
    public var description: String { rawValue }
}

extension Datadog.NotebooksResponseDataAttributes {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case published
    }
}
