public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Advisory: Hashable, Sendable, JSON.Coded {
        public var baseSeverity: String
        public var id: String
        public var severity: String?

        public init(baseSeverity: String, id: String, severity: String? = nil) {
            self.baseSeverity = baseSeverity
            self.id = id
            self.severity = severity
        }
    }
}
