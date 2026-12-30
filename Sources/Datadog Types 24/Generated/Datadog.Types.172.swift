public import Datadog_Types_1
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimelineCellResource: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.TimelineCell
        public var id: String
        public let type: Datadog.TimelineCellResource.TypeValue

        public init(attributes: Datadog.TimelineCell, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .timelineCell
        }

        private init(attributes: Datadog.TimelineCell, id: String, type: Datadog.TimelineCellResource.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.TimelineCellResource.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TimelineCellResource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case timelineCell = "timeline_cell"
    }
}
