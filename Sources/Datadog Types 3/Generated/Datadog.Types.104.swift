public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FolderPage: Hashable, Sendable, JSON.Coded {
        public var number: Int64
        public var size: Int64
        public var totalCount: Int64

        public init(number: Int64, size: Int64, totalCount: Int64) {
            self.number = number
            self.size = size
            self.totalCount = totalCount
        }
    }
}
