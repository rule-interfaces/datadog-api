public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AIGuardRedactionReplacement: Hashable, Sendable, JSON.Coded {
        public var path: String
        public var replacement: String

        public init(path: String, replacement: String) {
            self.path = path
            self.replacement = replacement
        }
    }
}
