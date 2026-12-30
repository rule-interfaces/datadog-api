public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HeatgridDiscretePresetColor: Hashable, Sendable, JSON.Coded {
        public let mode: Datadog.HeatgridDiscretePresetColor.Mode
        public var presetName: String
        public let source: Datadog.HeatgridDiscretePresetColor.Source

        public init(presetName: String) {
            self.presetName = presetName
            self.mode = .discrete
            self.source = .preset
        }

        private init(mode: Datadog.HeatgridDiscretePresetColor.Mode, presetName: String, source: Datadog.HeatgridDiscretePresetColor.Source) {
            self.mode = mode
            self.presetName = presetName
            self.source = source
        }
    }
}

extension Datadog.HeatgridDiscretePresetColor.Mode {
    public var description: String { rawValue }
}

extension Datadog.HeatgridDiscretePresetColor.Source {
    public var description: String { rawValue }
}

extension Datadog.HeatgridDiscretePresetColor {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case discrete
    }
}

extension Datadog.HeatgridDiscretePresetColor {
    public enum Source: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case preset
    }
}
