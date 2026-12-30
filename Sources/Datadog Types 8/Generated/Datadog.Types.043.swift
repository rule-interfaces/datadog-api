public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var handle: String
        public var name: String
        public var avatar: String?
        public var banner: Int64?
        public var description: String?
        public var hiddenModules: [String]?
        public var visibleModules: [String]?

        public init(handle: String, name: String, avatar: String? = nil, banner: Int64? = nil, description: String? = nil, hiddenModules: [String]? = nil, visibleModules: [String]? = nil) {
            self.handle = handle
            self.name = name
            self.avatar = avatar
            self.banner = banner
            self.description = description
            self.hiddenModules = hiddenModules
            self.visibleModules = visibleModules
        }
    }
}
