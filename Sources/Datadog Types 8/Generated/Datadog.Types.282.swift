public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestResultBrowserError: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var method: String?
        public var name: String?
        public var status: Int64?
        public var type: String?
        public var url: JSON?

        public init(description: String? = nil, method: String? = nil, name: String? = nil, status: Int64? = nil, type: String? = nil, url: JSON? = nil) {
            self.description = description
            self.method = method
            self.name = name
            self.status = status
            self.type = type
            self.url = url
        }
    }
}
