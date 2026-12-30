public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SeverityOverrideResult: Hashable, Sendable, JSON.Coded {
        public var detail: String
        public var findingId: String
        public var status: Int32
        public var title: String

        public init(detail: String, findingId: String, status: Int32, title: String) {
            self.detail = detail
            self.findingId = findingId
            self.status = status
            self.title = title
        }
    }
}
