extension LinkedIn.Post {
    public static let reserved: Set<Character> = ["|", "{", "}", "@", "[", "]", "(", ")", "<", ">", "#", "\\", "*", "_", "~"]

    public static func commentary(_ text: String) -> String {
        var result = ""
        var previous: Character? = nil
        let characters = Array(text)
        for (index, character) in characters.enumerated() {
            let next = index + 1 < characters.count ? characters[index + 1] : nil
            let hashtag =
                character == "#" && (previous.map(\.isWhitespace) ?? true)
                && (next?.isLetter == true || next?.isNumber == true)
            if reserved.contains(character), !hashtag { result.append("\\") }
            result.append(character)
            previous = character
        }
        return result
    }
}
