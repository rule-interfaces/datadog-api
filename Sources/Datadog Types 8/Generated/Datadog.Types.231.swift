public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestResultCIPipeline: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var number: Int64?
        public var url: String?

        public init(id: String? = nil, name: String? = nil, number: Int64? = nil, url: String? = nil) {
            self.id = id
            self.name = name
            self.number = number
            self.url = url
        }
    }
}
