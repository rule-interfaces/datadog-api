public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamConnectionAttributes: Hashable, Sendable, JSON.Coded {
        public var managedBy: String?
        public var source: String?

        public init(managedBy: String? = nil, source: String? = nil) {
            self.managedBy = managedBy
            self.source = source
        }
    }
}
