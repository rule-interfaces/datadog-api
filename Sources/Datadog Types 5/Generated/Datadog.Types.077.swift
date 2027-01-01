import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricMetaPage: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.MetricMetaPage.TypeValue.cursorLimit)
        public let type: Datadog.MetricMetaPage.TypeValue
        public var cursor: String?
        public var limit: Int32?
        public var nextCursor: String?

        public init(cursor: String? = nil, limit: Int32? = nil, nextCursor: String? = nil) {
            self.cursor = cursor
            self.limit = limit
            self.nextCursor = nextCursor
            self.type = .cursorLimit
        }

        private init(type: Datadog.MetricMetaPage.TypeValue, cursor: String?, limit: Int32?, nextCursor: String?) {
            self.type = type
            self.cursor = cursor
            self.limit = limit
            self.nextCursor = nextCursor
        }
    }
}

extension Datadog.MetricMetaPage.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MetricMetaPage {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cursorLimit = "cursor_limit"
    }
}
