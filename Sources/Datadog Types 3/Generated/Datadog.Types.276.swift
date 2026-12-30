public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetDetectedIntegration: Hashable, Sendable, JSON.Coded {
        public var escapedName: String?
        public var prefix: String?

        public init(escapedName: String? = nil, prefix: String? = nil) {
            self.escapedName = escapedName
            self.prefix = prefix
        }
    }
}
