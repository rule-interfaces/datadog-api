public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduleCreateRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var layers: [Datadog.ScheduleCreateRequestDataAttributesLayersItems]
        public var name: String
        public var timeZone: String
        public var maxResponders: Int64?

        public init(layers: [Datadog.ScheduleCreateRequestDataAttributesLayersItems], name: String, timeZone: String, maxResponders: Int64? = nil) {
            self.layers = layers
            self.name = name
            self.timeZone = timeZone
            self.maxResponders = maxResponders
        }
    }
}
