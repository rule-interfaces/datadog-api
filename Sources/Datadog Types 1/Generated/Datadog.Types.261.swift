public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssetOperatingSystem: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?
        public var version: String?

        public init(name: String, description: String? = nil, version: String? = nil) {
            self.name = name
            self.description = description
            self.version = version
        }
    }
}
