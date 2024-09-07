class Term {
    int? offset;
    String? value;

    Term({
        this.offset,
        this.value,
    });

    Term copyWith({
        int? offset,
        String? value,
    }) => 
        Term(
            offset: offset ?? this.offset,
            value: value ?? this.value,
        );

    factory Term.fromJson(Map<String, dynamic> json) => Term(
        offset: json["offset"],
        value: json["value"],
    );

    Map<String, dynamic> toJson() => {
        "offset": offset,
        "value": value,
    };
}
