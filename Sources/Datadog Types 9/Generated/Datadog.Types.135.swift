public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WidgetSearchMeta: Hashable, Sendable, JSON.Coded {
        public var createdByAnyoneTotal: Int64?
        public var createdByYouTotal: Int64?
        public var favoritedByYouTotal: Int64?
        public var filteredTotal: Int64?

        public init(createdByAnyoneTotal: Int64? = nil, createdByYouTotal: Int64? = nil, favoritedByYouTotal: Int64? = nil, filteredTotal: Int64? = nil) {
            self.createdByAnyoneTotal = createdByAnyoneTotal
            self.createdByYouTotal = createdByYouTotal
            self.favoritedByYouTotal = favoritedByYouTotal
            self.filteredTotal = filteredTotal
        }
    }
}
