public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimelineCellAuthorUser: Hashable, Sendable, JSON.Coded {
        public var content: Datadog.TimelineCellAuthorUserContent?
        public var type: String?

        public init(content: Datadog.TimelineCellAuthorUserContent? = nil, type: String? = nil) {
            self.content = content
            self.type = type
        }
    }
}
