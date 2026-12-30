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
    public struct NotebookResponseDataAttributes: Hashable, Sendable, JSON.Coded {
        public var cells: [Datadog.NotebookCellResponse]
        public var name: String
        @Absent(Datadog.NotebookResponseDataAttributes.Status.published)
        public let status: Datadog.NotebookResponseDataAttributes.Status
        public var time: Datadog.NotebookGlobalTime
        public var author: Datadog.NotebookAuthor?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var metadata: Datadog.NotebookMetadata?
        public var modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var templateVariables: [Datadog.NotebookTemplateVariable]?

        public init(
            cells: [Datadog.NotebookCellResponse],
            name: String,
            time: Datadog.NotebookGlobalTime,
            author: Datadog.NotebookAuthor? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            metadata: Datadog.NotebookMetadata? = nil,
            modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            templateVariables: [Datadog.NotebookTemplateVariable]? = nil
        ) {
            self.cells = cells
            self.name = name
            self.time = time
            self.author = author
            self.created = created
            self.metadata = metadata
            self.modified = modified
            self.templateVariables = templateVariables
            self.status = .published
        }

        private init(
            cells: [Datadog.NotebookCellResponse],
            name: String,
            status: Datadog.NotebookResponseDataAttributes.Status,
            time: Datadog.NotebookGlobalTime,
            author: Datadog.NotebookAuthor?,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            metadata: Datadog.NotebookMetadata?,
            modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            templateVariables: [Datadog.NotebookTemplateVariable]?
        ) {
            self.cells = cells
            self.name = name
            self.status = status
            self.time = time
            self.author = author
            self.created = created
            self.metadata = metadata
            self.modified = modified
            self.templateVariables = templateVariables
        }
    }
}

extension Datadog.NotebookResponseDataAttributes.Status {
    public var description: String { rawValue }
}

extension Datadog.NotebookResponseDataAttributes {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case published
    }
}
