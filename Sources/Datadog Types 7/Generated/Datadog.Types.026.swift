import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SlackUserBindingData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.SlackUserBindingData.TypeValue.teamId)
        public let type: Datadog.SlackUserBindingData.TypeValue
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
            self.type = .teamId
        }

        private init(type: Datadog.SlackUserBindingData.TypeValue, id: String?) {
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.SlackUserBindingData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SlackUserBindingData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamId = "team_id"
    }
}
