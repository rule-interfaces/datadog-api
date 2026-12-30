public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomFrameworkWithoutRequirements: Hashable, Sendable, JSON.Coded {
        public var handle: String
        public var name: String
        public var version: String
        public var description: String?
        public var iconUrl: String?

        public init(handle: String, name: String, version: String, description: String? = nil, iconUrl: String? = nil) {
            self.handle = handle
            self.name = name
            self.version = version
            self.description = description
            self.iconUrl = iconUrl
        }
    }
}
