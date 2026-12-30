public import Datadog_Types_1
public import Datadog_Types_3
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserJourneyFormulaGroupBy: Hashable, Sendable, JSON.Coded {
        public var facet: String
        public var limit: Int32?
        public var shouldExcludeMissing: Bool?
        public var sort: Datadog.FormulaAndFunctionEventQueryGroupBySort?
        public var target: Datadog.UserJourneySearchTarget?

        public init(
            facet: String,
            limit: Int32? = nil,
            shouldExcludeMissing: Bool? = nil,
            sort: Datadog.FormulaAndFunctionEventQueryGroupBySort? = nil,
            target: Datadog.UserJourneySearchTarget? = nil
        ) {
            self.facet = facet
            self.limit = limit
            self.shouldExcludeMissing = shouldExcludeMissing
            self.sort = sort
            self.target = target
        }
    }
}
