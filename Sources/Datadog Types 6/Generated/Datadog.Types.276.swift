public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OverrideRelationshipsScheduleData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.OverrideRelationshipsScheduleData.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .schedules
        }

        private init(id: String, type: Datadog.OverrideRelationshipsScheduleData.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.OverrideRelationshipsScheduleData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OverrideRelationshipsScheduleData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case schedules
    }
}
