// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'diary_model.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetDiaryIsarModelCollection on Isar {
  IsarCollection<DiaryIsarModel> get diaryIsarModels => this.collection();
}

const DiaryIsarModelSchema = CollectionSchema(
  name: r'DiaryIsarModel',
  id: 2119556920112745900,
  properties: {
    r'cipherText': PropertySchema(
      id: 0,
      name: r'cipherText',
      type: IsarType.string,
    ),
    r'date': PropertySchema(
      id: 1,
      name: r'date',
      type: IsarType.dateTime,
    ),
    r'diaryID': PropertySchema(
      id: 2,
      name: r'diaryID',
      type: IsarType.string,
    ),
    r'mac': PropertySchema(
      id: 3,
      name: r'mac',
      type: IsarType.string,
    ),
    r'nonce': PropertySchema(
      id: 4,
      name: r'nonce',
      type: IsarType.string,
    )
  },
  estimateSize: _diaryIsarModelEstimateSize,
  serialize: _diaryIsarModelSerialize,
  deserialize: _diaryIsarModelDeserialize,
  deserializeProp: _diaryIsarModelDeserializeProp,
  idName: r'id',
  indexes: {
    r'diaryID': IndexSchema(
      id: -1365644000602158719,
      name: r'diaryID',
      unique: true,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'diaryID',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {},
  getId: _diaryIsarModelGetId,
  getLinks: _diaryIsarModelGetLinks,
  attach: _diaryIsarModelAttach,
  version: '3.3.0',
);

int _diaryIsarModelEstimateSize(
  DiaryIsarModel object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.cipherText.length * 3;
  bytesCount += 3 + object.diaryID.length * 3;
  bytesCount += 3 + object.mac.length * 3;
  bytesCount += 3 + object.nonce.length * 3;
  return bytesCount;
}

void _diaryIsarModelSerialize(
  DiaryIsarModel object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.cipherText);
  writer.writeDateTime(offsets[1], object.date);
  writer.writeString(offsets[2], object.diaryID);
  writer.writeString(offsets[3], object.mac);
  writer.writeString(offsets[4], object.nonce);
}

DiaryIsarModel _diaryIsarModelDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = DiaryIsarModel(
    cipherText: reader.readString(offsets[0]),
    date: reader.readDateTime(offsets[1]),
    diaryID: reader.readString(offsets[2]),
    mac: reader.readString(offsets[3]),
    nonce: reader.readString(offsets[4]),
  );
  object.id = id;
  return object;
}

P _diaryIsarModelDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readString(offset)) as P;
    case 1:
      return (reader.readDateTime(offset)) as P;
    case 2:
      return (reader.readString(offset)) as P;
    case 3:
      return (reader.readString(offset)) as P;
    case 4:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _diaryIsarModelGetId(DiaryIsarModel object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _diaryIsarModelGetLinks(DiaryIsarModel object) {
  return [];
}

void _diaryIsarModelAttach(
    IsarCollection<dynamic> col, Id id, DiaryIsarModel object) {
  object.id = id;
}

extension DiaryIsarModelByIndex on IsarCollection<DiaryIsarModel> {
  Future<DiaryIsarModel?> getByDiaryID(String diaryID) {
    return getByIndex(r'diaryID', [diaryID]);
  }

  DiaryIsarModel? getByDiaryIDSync(String diaryID) {
    return getByIndexSync(r'diaryID', [diaryID]);
  }

  Future<bool> deleteByDiaryID(String diaryID) {
    return deleteByIndex(r'diaryID', [diaryID]);
  }

  bool deleteByDiaryIDSync(String diaryID) {
    return deleteByIndexSync(r'diaryID', [diaryID]);
  }

  Future<List<DiaryIsarModel?>> getAllByDiaryID(List<String> diaryIDValues) {
    final values = diaryIDValues.map((e) => [e]).toList();
    return getAllByIndex(r'diaryID', values);
  }

  List<DiaryIsarModel?> getAllByDiaryIDSync(List<String> diaryIDValues) {
    final values = diaryIDValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'diaryID', values);
  }

  Future<int> deleteAllByDiaryID(List<String> diaryIDValues) {
    final values = diaryIDValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'diaryID', values);
  }

  int deleteAllByDiaryIDSync(List<String> diaryIDValues) {
    final values = diaryIDValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'diaryID', values);
  }

  Future<Id> putByDiaryID(DiaryIsarModel object) {
    return putByIndex(r'diaryID', object);
  }

  Id putByDiaryIDSync(DiaryIsarModel object, {bool saveLinks = true}) {
    return putByIndexSync(r'diaryID', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByDiaryID(List<DiaryIsarModel> objects) {
    return putAllByIndex(r'diaryID', objects);
  }

  List<Id> putAllByDiaryIDSync(List<DiaryIsarModel> objects,
      {bool saveLinks = true}) {
    return putAllByIndexSync(r'diaryID', objects, saveLinks: saveLinks);
  }
}

extension DiaryIsarModelQueryWhereSort
    on QueryBuilder<DiaryIsarModel, DiaryIsarModel, QWhere> {
  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension DiaryIsarModelQueryWhere
    on QueryBuilder<DiaryIsarModel, DiaryIsarModel, QWhereClause> {
  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterWhereClause> idEqualTo(
      Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterWhereClause> idNotEqualTo(
      Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterWhereClause> idGreaterThan(
      Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterWhereClause> idLessThan(
      Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterWhereClause> idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerId,
        includeLower: includeLower,
        upper: upperId,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterWhereClause>
      diaryIDEqualTo(String diaryID) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'diaryID',
        value: [diaryID],
      ));
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterWhereClause>
      diaryIDNotEqualTo(String diaryID) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'diaryID',
              lower: [],
              upper: [diaryID],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'diaryID',
              lower: [diaryID],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'diaryID',
              lower: [diaryID],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'diaryID',
              lower: [],
              upper: [diaryID],
              includeUpper: false,
            ));
      }
    });
  }
}

extension DiaryIsarModelQueryFilter
    on QueryBuilder<DiaryIsarModel, DiaryIsarModel, QFilterCondition> {
  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterFilterCondition>
      cipherTextEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'cipherText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterFilterCondition>
      cipherTextGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'cipherText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterFilterCondition>
      cipherTextLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'cipherText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterFilterCondition>
      cipherTextBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'cipherText',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterFilterCondition>
      cipherTextStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'cipherText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterFilterCondition>
      cipherTextEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'cipherText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterFilterCondition>
      cipherTextContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'cipherText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterFilterCondition>
      cipherTextMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'cipherText',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterFilterCondition>
      cipherTextIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'cipherText',
        value: '',
      ));
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterFilterCondition>
      cipherTextIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'cipherText',
        value: '',
      ));
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterFilterCondition>
      dateEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'date',
        value: value,
      ));
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterFilterCondition>
      dateGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'date',
        value: value,
      ));
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterFilterCondition>
      dateLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'date',
        value: value,
      ));
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterFilterCondition>
      dateBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'date',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterFilterCondition>
      diaryIDEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'diaryID',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterFilterCondition>
      diaryIDGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'diaryID',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterFilterCondition>
      diaryIDLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'diaryID',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterFilterCondition>
      diaryIDBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'diaryID',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterFilterCondition>
      diaryIDStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'diaryID',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterFilterCondition>
      diaryIDEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'diaryID',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterFilterCondition>
      diaryIDContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'diaryID',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterFilterCondition>
      diaryIDMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'diaryID',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterFilterCondition>
      diaryIDIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'diaryID',
        value: '',
      ));
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterFilterCondition>
      diaryIDIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'diaryID',
        value: '',
      ));
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterFilterCondition> idEqualTo(
      Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterFilterCondition>
      idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterFilterCondition>
      idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterFilterCondition> idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterFilterCondition>
      macEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'mac',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterFilterCondition>
      macGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'mac',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterFilterCondition>
      macLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'mac',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterFilterCondition>
      macBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'mac',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterFilterCondition>
      macStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'mac',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterFilterCondition>
      macEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'mac',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterFilterCondition>
      macContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'mac',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterFilterCondition>
      macMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'mac',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterFilterCondition>
      macIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'mac',
        value: '',
      ));
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterFilterCondition>
      macIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'mac',
        value: '',
      ));
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterFilterCondition>
      nonceEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'nonce',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterFilterCondition>
      nonceGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'nonce',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterFilterCondition>
      nonceLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'nonce',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterFilterCondition>
      nonceBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'nonce',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterFilterCondition>
      nonceStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'nonce',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterFilterCondition>
      nonceEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'nonce',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterFilterCondition>
      nonceContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'nonce',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterFilterCondition>
      nonceMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'nonce',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterFilterCondition>
      nonceIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'nonce',
        value: '',
      ));
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterFilterCondition>
      nonceIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'nonce',
        value: '',
      ));
    });
  }
}

extension DiaryIsarModelQueryObject
    on QueryBuilder<DiaryIsarModel, DiaryIsarModel, QFilterCondition> {}

extension DiaryIsarModelQueryLinks
    on QueryBuilder<DiaryIsarModel, DiaryIsarModel, QFilterCondition> {}

extension DiaryIsarModelQuerySortBy
    on QueryBuilder<DiaryIsarModel, DiaryIsarModel, QSortBy> {
  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterSortBy>
      sortByCipherText() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cipherText', Sort.asc);
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterSortBy>
      sortByCipherTextDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cipherText', Sort.desc);
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterSortBy> sortByDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'date', Sort.asc);
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterSortBy> sortByDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'date', Sort.desc);
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterSortBy> sortByDiaryID() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'diaryID', Sort.asc);
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterSortBy>
      sortByDiaryIDDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'diaryID', Sort.desc);
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterSortBy> sortByMac() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'mac', Sort.asc);
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterSortBy> sortByMacDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'mac', Sort.desc);
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterSortBy> sortByNonce() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'nonce', Sort.asc);
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterSortBy> sortByNonceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'nonce', Sort.desc);
    });
  }
}

extension DiaryIsarModelQuerySortThenBy
    on QueryBuilder<DiaryIsarModel, DiaryIsarModel, QSortThenBy> {
  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterSortBy>
      thenByCipherText() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cipherText', Sort.asc);
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterSortBy>
      thenByCipherTextDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cipherText', Sort.desc);
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterSortBy> thenByDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'date', Sort.asc);
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterSortBy> thenByDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'date', Sort.desc);
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterSortBy> thenByDiaryID() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'diaryID', Sort.asc);
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterSortBy>
      thenByDiaryIDDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'diaryID', Sort.desc);
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterSortBy> thenByMac() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'mac', Sort.asc);
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterSortBy> thenByMacDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'mac', Sort.desc);
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterSortBy> thenByNonce() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'nonce', Sort.asc);
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QAfterSortBy> thenByNonceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'nonce', Sort.desc);
    });
  }
}

extension DiaryIsarModelQueryWhereDistinct
    on QueryBuilder<DiaryIsarModel, DiaryIsarModel, QDistinct> {
  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QDistinct> distinctByCipherText(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'cipherText', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QDistinct> distinctByDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'date');
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QDistinct> distinctByDiaryID(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'diaryID', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QDistinct> distinctByMac(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'mac', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<DiaryIsarModel, DiaryIsarModel, QDistinct> distinctByNonce(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'nonce', caseSensitive: caseSensitive);
    });
  }
}

extension DiaryIsarModelQueryProperty
    on QueryBuilder<DiaryIsarModel, DiaryIsarModel, QQueryProperty> {
  QueryBuilder<DiaryIsarModel, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<DiaryIsarModel, String, QQueryOperations> cipherTextProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'cipherText');
    });
  }

  QueryBuilder<DiaryIsarModel, DateTime, QQueryOperations> dateProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'date');
    });
  }

  QueryBuilder<DiaryIsarModel, String, QQueryOperations> diaryIDProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'diaryID');
    });
  }

  QueryBuilder<DiaryIsarModel, String, QQueryOperations> macProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'mac');
    });
  }

  QueryBuilder<DiaryIsarModel, String, QQueryOperations> nonceProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'nonce');
    });
  }
}
