public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationAttributes: Hashable, Sendable, JSON.Coded {
        public var categories: [String]
        public var description: String
        public var installed: Bool
        public var title: String

        public init(categories: [String], description: String, installed: Bool, title: String) {
            self.categories = categories
            self.description = description
            self.installed = installed
            self.title = title
        }
    }
}
