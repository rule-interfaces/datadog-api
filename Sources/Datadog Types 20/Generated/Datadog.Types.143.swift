public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseCountResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CaseCountResponseAttributes
        public var id: String
        public var type: String

        public init(attributes: Datadog.CaseCountResponseAttributes, id: String, type: String) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}
