public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorklflowGetInstanceResponseDataAttributes: Hashable, Sendable, JSON.Coded {
        public var id: String?
        @Rest
        public var additional: [String: JSON]

        public init(id: String? = nil, additional: [String: JSON] = [:]) {
            self.id = id
            self.additional = additional
        }
    }
}
