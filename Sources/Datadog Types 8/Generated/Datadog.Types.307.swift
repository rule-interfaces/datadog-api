public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TableWidgetTextFormatReplaceSubstring: Hashable, Sendable, JSON.Coded {
        public var substring: String
        public let type: Datadog.TableWidgetTextFormatReplaceSubstring.TypeValue
        public var with: String

        public init(substring: String, with: String) {
            self.substring = substring
            self.with = with
            self.type = .substring
        }

        private init(substring: String, type: Datadog.TableWidgetTextFormatReplaceSubstring.TypeValue, with: String) {
            self.substring = substring
            self.type = type
            self.with = with
        }
    }
}

extension Datadog.TableWidgetTextFormatReplaceSubstring.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TableWidgetTextFormatReplaceSubstring {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case substring
    }
}
