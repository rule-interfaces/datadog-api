public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityAgentInvestigationEntity: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var value: String
        public var subType: String?

        public init(type: String, value: String, subType: String? = nil) {
            self.type = type
            self.value = value
            self.subType = subType
        }
    }
}
