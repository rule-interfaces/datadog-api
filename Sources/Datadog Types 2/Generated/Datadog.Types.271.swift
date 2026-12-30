public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeLocation: Hashable, Sendable, JSON.Coded {
        public var location: String
        public var filePath: String?
        public var method: String?

        public init(location: String, filePath: String? = nil, method: String? = nil) {
            self.location = location
            self.filePath = filePath
            self.method = method
        }
    }
}
