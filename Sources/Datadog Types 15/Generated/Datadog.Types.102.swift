public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TableRowResourceData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.TableRowResourceData.TypeValue
        public var attributes: Datadog.TableRowResourceDataAttributes?
        public var id: String?

        public init(attributes: Datadog.TableRowResourceDataAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .row
        }

        private init(type: Datadog.TableRowResourceData.TypeValue, attributes: Datadog.TableRowResourceDataAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.TableRowResourceData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TableRowResourceData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case row
    }
}
