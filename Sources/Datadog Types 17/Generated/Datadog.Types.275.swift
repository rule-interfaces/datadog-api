public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HeatgridSort: Hashable, Sendable, JSON.Coded {
        public let nestingDisplay: Datadog.HeatgridSort.NestingDisplay
        public var sortBy: Datadog.HeatgridSortBy

        public init(sortBy: Datadog.HeatgridSortBy) {
            self.sortBy = sortBy
            self.nestingDisplay = .flat
        }

        private init(nestingDisplay: Datadog.HeatgridSort.NestingDisplay, sortBy: Datadog.HeatgridSortBy) {
            self.nestingDisplay = nestingDisplay
            self.sortBy = sortBy
        }
    }
}

extension Datadog.HeatgridSort.NestingDisplay {
    public var description: String { rawValue }
}

extension Datadog.HeatgridSort {
    public enum NestingDisplay: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case flat
    }
}
