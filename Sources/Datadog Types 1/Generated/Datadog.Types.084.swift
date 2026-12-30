public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckCanDeleteMonitorResponseData: Hashable, Sendable, JSON.Coded {
        public var ok: [Int64]?

        public init(ok: [Int64]? = nil) {
            self.ok = ok
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckCanDeleteSLOResponseData: Hashable, Sendable, JSON.Coded {
        public var ok: [String]?

        public init(ok: [String]? = nil) {
            self.ok = ok
        }
    }
}
