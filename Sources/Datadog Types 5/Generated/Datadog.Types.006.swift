public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorAsset: Hashable, Sendable, JSON.Coded {
        public let category: Datadog.MonitorAsset.Category
        public var name: String
        public var url: String
        public var resourceKey: String?
        public var resourceType: String?

        public init(name: String, url: String, resourceKey: String? = nil, resourceType: String? = nil) {
            self.name = name
            self.url = url
            self.resourceKey = resourceKey
            self.resourceType = resourceType
            self.category = .runbook
        }

        private init(category: Datadog.MonitorAsset.Category, name: String, url: String, resourceKey: String?, resourceType: String?) {
            self.category = category
            self.name = name
            self.url = url
            self.resourceKey = resourceKey
            self.resourceType = resourceType
        }
    }
}

extension Datadog.MonitorAsset.Category {
    public var description: String { rawValue }
}

extension Datadog.MonitorAsset {
    public enum Category: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case runbook
    }
}
