public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HeatgridGradientCustomColor: Hashable, Sendable, JSON.Coded {
        public let mode: Datadog.HeatgridGradientCustomColor.Mode
        public let source: Datadog.HeatgridGradientCustomColor.Source
        public var stops: [Datadog.HeatgridColorStop]

        public init(stops: [Datadog.HeatgridColorStop]) {
            self.stops = stops
            self.mode = .gradient
            self.source = .custom
        }

        private init(mode: Datadog.HeatgridGradientCustomColor.Mode, source: Datadog.HeatgridGradientCustomColor.Source, stops: [Datadog.HeatgridColorStop]) {
            self.mode = mode
            self.source = source
            self.stops = stops
        }
    }
}

extension Datadog.HeatgridGradientCustomColor.Mode {
    public var description: String { rawValue }
}

extension Datadog.HeatgridGradientCustomColor.Source {
    public var description: String { rawValue }
}

extension Datadog.HeatgridGradientCustomColor {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gradient
    }
}

extension Datadog.HeatgridGradientCustomColor {
    public enum Source: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case custom
    }
}
