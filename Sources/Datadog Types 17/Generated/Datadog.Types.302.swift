public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HeatgridDiscreteCustomColor: Hashable, Sendable, JSON.Coded {
        public var bins: [Datadog.HeatgridColorBin]
        public let mode: Datadog.HeatgridDiscreteCustomColor.Mode
        public let source: Datadog.HeatgridDiscreteCustomColor.Source

        public init(bins: [Datadog.HeatgridColorBin]) {
            self.bins = bins
            self.mode = .discrete
            self.source = .custom
        }

        private init(bins: [Datadog.HeatgridColorBin], mode: Datadog.HeatgridDiscreteCustomColor.Mode, source: Datadog.HeatgridDiscreteCustomColor.Source) {
            self.bins = bins
            self.mode = mode
            self.source = source
        }
    }
}

extension Datadog.HeatgridDiscreteCustomColor.Mode {
    public var description: String { rawValue }
}

extension Datadog.HeatgridDiscreteCustomColor.Source {
    public var description: String { rawValue }
}

extension Datadog.HeatgridDiscreteCustomColor {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case discrete
    }
}

extension Datadog.HeatgridDiscreteCustomColor {
    public enum Source: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case custom
    }
}
