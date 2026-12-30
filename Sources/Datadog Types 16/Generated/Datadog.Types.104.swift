public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomFrameworkDataAttributes: Hashable, Sendable, JSON.Coded {
        public var handle: String
        public var name: String
        public var requirements: [Datadog.CustomFrameworkRequirement]
        public var version: String
        public var description: String?
        public var iconUrl: String?

        public init(handle: String, name: String, requirements: [Datadog.CustomFrameworkRequirement], version: String, description: String? = nil, iconUrl: String? = nil) {
            self.handle = handle
            self.name = name
            self.requirements = requirements
            self.version = version
            self.description = description
            self.iconUrl = iconUrl
        }
    }
}
