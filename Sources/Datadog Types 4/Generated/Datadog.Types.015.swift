public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsIndexesOrder: Hashable, Sendable, JSON.Coded {
        public var indexNames: [String]

        public init(indexNames: [String]) {
            self.indexNames = indexNames
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsDailyLimitReset: Hashable, Sendable, JSON.Coded {
        public var resetTime: String?
        public var resetUtcOffset: String?

        public init(resetTime: String? = nil, resetUtcOffset: String? = nil) {
            self.resetTime = resetTime
            self.resetUtcOffset = resetUtcOffset
        }
    }
}
