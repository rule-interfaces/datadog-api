public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_3
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpsertFormVersionDataAttributes: Hashable, Sendable, JSON.Coded {
        public var dataDefinition: Datadog.FormDataDefinition
        public var state: Datadog.UpsertFormVersionDataAttributes.State
        public var uiDefinition: Datadog.FormUiDefinition
        public var upsertParams: Datadog.UpsertFormVersionUpsertParams

        public init(
            dataDefinition: Datadog.FormDataDefinition,
            state: Datadog.UpsertFormVersionDataAttributes.State,
            uiDefinition: Datadog.FormUiDefinition,
            upsertParams: Datadog.UpsertFormVersionUpsertParams
        ) {
            self.dataDefinition = dataDefinition
            self.state = state
            self.uiDefinition = uiDefinition
            self.upsertParams = upsertParams
        }
    }
}

extension Datadog.UpsertFormVersionDataAttributes.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "draft": .draft
            case "frozen": .frozen
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "draft"
        case .frozen: "frozen"
        case .other(let value): value
        }
    }
}

extension Datadog.UpsertFormVersionDataAttributes {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case frozen
        case other(String)
    }
}
