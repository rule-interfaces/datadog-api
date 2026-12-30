public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CIAppHostInfo: Hashable, Sendable, JSON.Coded {
        public var hostname: String?
        public var labels: [String]?
        public var name: String?
        public var workspace: String?

        public init(hostname: String? = nil, labels: [String]? = nil, name: String? = nil, workspace: String? = nil) {
            self.hostname = hostname
            self.labels = labels
            self.name = name
            self.workspace = workspace
        }
    }
}
