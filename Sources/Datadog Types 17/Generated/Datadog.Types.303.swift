public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HeatgridTextFormatRule: Hashable, Sendable, JSON.Coded {
        public var match: Datadog.HeatgridTextFormatMatch
        public var replace: Datadog.HeatgridTextFormatReplace?

        public init(match: Datadog.HeatgridTextFormatMatch, replace: Datadog.HeatgridTextFormatReplace? = nil) {
            self.match = match
            self.replace = replace
        }
    }
}
