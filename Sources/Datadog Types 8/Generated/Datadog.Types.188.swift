public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct TeamHierarchyMembersOffsetPage: Hashable, Sendable, JSON.Coded {
        public var firstOffset: Int64
        public var limit: Int64
        public var offset: Int64
        public var total: Int64
        public let type: Datadog.TeamHierarchyMembersOffsetPage.TypeValue
        public var lastOffset: Int64?
        public var nextOffset: Int64?
        public var prevOffset: Int64?

        public init(firstOffset: Int64, limit: Int64, offset: Int64, total: Int64, lastOffset: Int64? = nil, nextOffset: Int64? = nil, prevOffset: Int64? = nil) {
            self.firstOffset = firstOffset
            self.limit = limit
            self.offset = offset
            self.total = total
            self.lastOffset = lastOffset
            self.nextOffset = nextOffset
            self.prevOffset = prevOffset
            self.type = .offsetLimit
        }

        private init(
            firstOffset: Int64,
            limit: Int64,
            offset: Int64,
            total: Int64,
            type: Datadog.TeamHierarchyMembersOffsetPage.TypeValue,
            lastOffset: Int64?,
            nextOffset: Int64?,
            prevOffset: Int64?
        ) {
            self.firstOffset = firstOffset
            self.limit = limit
            self.offset = offset
            self.total = total
            self.type = type
            self.lastOffset = lastOffset
            self.nextOffset = nextOffset
            self.prevOffset = prevOffset
        }
    }
}

extension Datadog.TeamHierarchyMembersOffsetPage.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TeamHierarchyMembersOffsetPage {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case offsetLimit = "offset_limit"
    }
}
