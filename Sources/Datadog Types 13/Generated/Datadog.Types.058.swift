public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnCallTeamData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.OnCallTeamAttributes
        public var id: String
        public let type: Datadog.OnCallTeamData.TypeValue

        public init(attributes: Datadog.OnCallTeamAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .teams
        }

        private init(attributes: Datadog.OnCallTeamAttributes, id: String, type: Datadog.OnCallTeamData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.OnCallTeamData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OnCallTeamData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teams
    }
}
