class GeoJsonRoot {
  List<ConstituencyFeature>? features;

  GeoJsonRoot({
    this.features,
  });

  factory GeoJsonRoot.fromJson(
      Map<String, dynamic> json) {
    return GeoJsonRoot(
      features: (json['features'] as List?)
          ?.map(
            (e) => ConstituencyFeature.fromJson(e),
      )
          .toList(),
    );
  }
}

class ConstituencyFeature {
  ConstituencyProperties? properties;

  ConstituencyFeature({
    this.properties,
  });

  factory ConstituencyFeature.fromJson(
      Map<String, dynamic> json) {
    return ConstituencyFeature(
      properties: json['properties'] != null
          ? ConstituencyProperties.fromJson(
        json['properties'],
      )
          : null,
    );
  }
}

class ConstituencyProperties {
  String? acName;

  ConstituencyProperties({
    this.acName,
  });

  factory ConstituencyProperties.fromJson(
      Map<String, dynamic> json) {
    return ConstituencyProperties(
      acName: json['ac_name'],
    );
  }
}