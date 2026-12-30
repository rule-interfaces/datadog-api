public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Library: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var additionalNames: [String]?
        public var version: String?

        public init(name: String, additionalNames: [String]? = nil, version: String? = nil) {
            self.name = name
            self.additionalNames = additionalNames
            self.version = version
        }
    }
}
