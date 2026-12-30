import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerImageMetaPage: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.ContainerImageMetaPage.TypeValue.cursorLimit)
        public let type: Datadog.ContainerImageMetaPage.TypeValue
        public var cursor: String?
        public var limit: Int32?
        public var nextCursor: String?
        public var prevCursor: String?
        public var total: Int64?

        public init(cursor: String? = nil, limit: Int32? = nil, nextCursor: String? = nil, prevCursor: String? = nil, total: Int64? = nil) {
            self.cursor = cursor
            self.limit = limit
            self.nextCursor = nextCursor
            self.prevCursor = prevCursor
            self.total = total
            self.type = .cursorLimit
        }

        private init(type: Datadog.ContainerImageMetaPage.TypeValue, cursor: String?, limit: Int32?, nextCursor: String?, prevCursor: String?, total: Int64?) {
            self.type = type
            self.cursor = cursor
            self.limit = limit
            self.nextCursor = nextCursor
            self.prevCursor = prevCursor
            self.total = total
        }
    }
}

extension Datadog.ContainerImageMetaPage.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ContainerImageMetaPage {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cursorLimit = "cursor_limit"
    }
}
