public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentOnCallPageTarget: Hashable, Sendable, JSON.Coded {
        public var identifier: String
        public var type: String

        public init(identifier: String, type: String) {
            self.identifier = identifier
            self.type = type
        }
    }
}
