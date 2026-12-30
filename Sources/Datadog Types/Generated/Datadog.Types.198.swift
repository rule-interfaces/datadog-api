public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotebookToplistCellAttributes: Hashable, Sendable, JSON.Coded {
        public var definition: Datadog.ToplistWidgetDefinition
        public var graphSize: Datadog.NotebookToplistCellAttributes.GraphSize?
        public var splitBy: Datadog.NotebookSplitBy?
        public var time: Datadog.NotebookCellTime?

        public init(
            definition: Datadog.ToplistWidgetDefinition,
            graphSize: Datadog.NotebookToplistCellAttributes.GraphSize? = nil,
            splitBy: Datadog.NotebookSplitBy? = nil,
            time: Datadog.NotebookCellTime? = nil
        ) {
            self.definition = definition
            self.graphSize = graphSize
            self.splitBy = splitBy
            self.time = time
        }
    }
}

extension Datadog.NotebookToplistCellAttributes.GraphSize {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "xs": .xs
            case "s": .s
            case "m": .m
            case "l": .l
            case "xl": .xl
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .xs: "xs"
        case .s: "s"
        case .m: "m"
        case .l: "l"
        case .xl: "xl"
        case .other(let value): value
        }
    }
}

extension Datadog.NotebookToplistCellAttributes {
    public enum GraphSize: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case xs
        case s
        case m
        case l
        case xl
        case other(String)
    }
}
