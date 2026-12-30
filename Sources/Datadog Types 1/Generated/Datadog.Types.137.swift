public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSNamespacesResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var namespaces: [String]

        public init(namespaces: [String]) {
            self.namespaces = namespaces
        }
    }
}
