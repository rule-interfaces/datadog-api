public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseCountGroupValue: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var value: String

        public init(count: Int64, value: String) {
            self.count = count
            self.value = value
        }
    }
}
