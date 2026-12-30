public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HeatgridGradientPresetColor: Hashable, Sendable, JSON.Coded {
        public let mode: Datadog.HeatgridGradientPresetColor.Mode
        public var presetName: String
        public let source: Datadog.HeatgridGradientPresetColor.Source

        public init(presetName: String) {
            self.presetName = presetName
            self.mode = .gradient
            self.source = .preset
        }

        private init(mode: Datadog.HeatgridGradientPresetColor.Mode, presetName: String, source: Datadog.HeatgridGradientPresetColor.Source) {
            self.mode = mode
            self.presetName = presetName
            self.source = source
        }
    }
}

extension Datadog.HeatgridGradientPresetColor.Mode {
    public var description: String { rawValue }
}

extension Datadog.HeatgridGradientPresetColor.Source {
    public var description: String { rawValue }
}

extension Datadog.HeatgridGradientPresetColor {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gradient
    }
}

extension Datadog.HeatgridGradientPresetColor {
    public enum Source: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case preset
    }
}
