public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListInvestigationsResponseDataAttributes: Hashable, Sendable, JSON.Coded {
        public var status: String
        public var title: String

        public init(status: String, title: String) {
            self.status = status
            self.title = title
        }
    }
}
