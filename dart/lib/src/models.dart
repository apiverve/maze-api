/// Response models for the Maze Generator API.

/// API Response wrapper.
class MazeResponse {
  final String status;
  final dynamic error;
  final MazeData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  MazeResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory MazeResponse.fromJson(Map<String, dynamic> json) => MazeResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? MazeData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the Maze Generator API.

class MazeData {
  num? width;
  num? height;
  String? difficulty;
  MazeDataStart? start;
  MazeDataEnd? end;
  List<List<num>>? grid;
  String? html;
  MazeDataImage? image;
  MazeDataSolutionimage? solutionImage;

  MazeData({
    this.width,
    this.height,
    this.difficulty,
    this.start,
    this.end,
    this.grid,
    this.html,
    this.image,
    this.solutionImage,
  });

  factory MazeData.fromJson(Map<String, dynamic> json) => MazeData(
      width: json['width'],
      height: json['height'],
      difficulty: json['difficulty'],
      start: json['start'] != null ? MazeDataStart.fromJson(json['start']) : null,
      end: json['end'] != null ? MazeDataEnd.fromJson(json['end']) : null,
      grid: json['grid'] == null ? null : (json['grid'] as List).map((e0) => (e0 as List).map((e1) => e1 as num).toList()).toList(),
      html: json['html'],
      image: json['image'] != null ? MazeDataImage.fromJson(json['image']) : null,
      solutionImage: json['solutionImage'] != null ? MazeDataSolutionimage.fromJson(json['solutionImage']) : null,
    );
}

class MazeDataStart {
  num? x;
  num? y;

  MazeDataStart({
    this.x,
    this.y,
  });

  factory MazeDataStart.fromJson(Map<String, dynamic> json) => MazeDataStart(
      x: json['x'],
      y: json['y'],
    );
}

class MazeDataEnd {
  num? x;
  num? y;

  MazeDataEnd({
    this.x,
    this.y,
  });

  factory MazeDataEnd.fromJson(Map<String, dynamic> json) => MazeDataEnd(
      x: json['x'],
      y: json['y'],
    );
}

class MazeDataImage {
  String? imageName;
  String? format;
  String? downloadURL;
  num? expires;

  MazeDataImage({
    this.imageName,
    this.format,
    this.downloadURL,
    this.expires,
  });

  factory MazeDataImage.fromJson(Map<String, dynamic> json) => MazeDataImage(
      imageName: json['imageName'],
      format: json['format'],
      downloadURL: json['downloadURL'],
      expires: json['expires'],
    );
}

class MazeDataSolutionimage {
  String? imageName;
  String? format;
  String? downloadURL;
  num? expires;

  MazeDataSolutionimage({
    this.imageName,
    this.format,
    this.downloadURL,
    this.expires,
  });

  factory MazeDataSolutionimage.fromJson(Map<String, dynamic> json) => MazeDataSolutionimage(
      imageName: json['imageName'],
      format: json['format'],
      downloadURL: json['downloadURL'],
      expires: json['expires'],
    );
}

class MazeRequest {
  int? width;
  int? height;
  String? difficulty;
  bool? image;
  bool? solutionImage;

  MazeRequest({
    this.width,
    this.height,
    this.difficulty,
    this.image,
    this.solutionImage,
  });

  Map<String, dynamic> toJson() => {
      if (width != null) 'width': width,
      if (height != null) 'height': height,
      if (difficulty != null) 'difficulty': difficulty,
      if (image != null) 'image': image,
      if (solutionImage != null) 'solutionImage': solutionImage,
    };
}
