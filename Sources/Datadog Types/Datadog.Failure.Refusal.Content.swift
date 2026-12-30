import JSON
import JSON_Macros

extension Datadog.Failure.Refusal {
    @Coded(nulls: .omitted)
    struct Content: JSON.Coded {
        var errors: [JSON]?
        var code: Int32?
        var message: String?
    }
}

extension Datadog.Failure.Refusal.Content {
    var explanations: [Datadog.Failure.Explanation] {
        guard let errors else {
            guard code != nil || message != nil else { return [] }
            return [Datadog.Failure.Explanation(code: code.map { "\($0)" }, detail: message)]
        }
        return errors.compactMap { error in
            do throws(JSON.Error) {
                guard !error.isString else { return Datadog.Failure.Explanation(detail: try String.coder.parse(json: error)) }
                return try Datadog.Failure.Explanation.coder.parse(json: error)
            } catch {
                return nil
            }
        }
    }
}
