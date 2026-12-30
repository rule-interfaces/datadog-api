public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentTimelineCellMarkdownCreateAttributes: Hashable, Sendable, JSON.Coded {
        public let cellType: Datadog.IncidentTimelineCellMarkdownCreateAttributes.CellType
        public var content: Datadog.IncidentTimelineCellMarkdownCreateAttributesContent
        public var important: Bool?

        public init(content: Datadog.IncidentTimelineCellMarkdownCreateAttributesContent, important: Bool? = nil) {
            self.content = content
            self.important = important
            self.cellType = .markdown
        }

        private init(cellType: Datadog.IncidentTimelineCellMarkdownCreateAttributes.CellType, content: Datadog.IncidentTimelineCellMarkdownCreateAttributesContent, important: Bool?) {
            self.cellType = cellType
            self.content = content
            self.important = important
        }
    }
}

extension Datadog.IncidentTimelineCellMarkdownCreateAttributes.CellType {
    public var description: String { rawValue }
}

extension Datadog.IncidentTimelineCellMarkdownCreateAttributes {
    public enum CellType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case markdown
    }
}
