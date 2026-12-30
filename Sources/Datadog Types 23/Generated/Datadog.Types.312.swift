public import Datadog_Types_1
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HostMapWidgetProjection: Hashable, Sendable, JSON.Coded {
        public var dimensions: [Datadog.HostMapWidgetProjectionDimensionMapping]
        public let type: Datadog.HostMapWidgetProjection.TypeValue

        public init(dimensions: [Datadog.HostMapWidgetProjectionDimensionMapping]) {
            self.dimensions = dimensions
            self.type = .hostmap
        }

        private init(dimensions: [Datadog.HostMapWidgetProjectionDimensionMapping], type: Datadog.HostMapWidgetProjection.TypeValue) {
            self.dimensions = dimensions
            self.type = type
        }
    }
}

extension Datadog.HostMapWidgetProjection.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.HostMapWidgetProjection {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case hostmap
    }
}
