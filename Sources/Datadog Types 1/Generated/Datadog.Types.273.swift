public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentHealthRemediationScript: Hashable, Sendable, JSON.Coded {
        public var requiresRoot: Bool
        public var content: String?
        public var filename: String?
        public var language: String?
        public var languageVersion: String?

        public init(requiresRoot: Bool, content: String? = nil, filename: String? = nil, language: String? = nil, languageVersion: String? = nil) {
            self.requiresRoot = requiresRoot
            self.content = content
            self.filename = filename
            self.language = language
            self.languageVersion = languageVersion
        }
    }
}
