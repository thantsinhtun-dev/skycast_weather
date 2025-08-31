abstract class BaseMapper<M, E> {
  E toEntity(M model);
  M toModel(E entity);

  E fromJson(Map<String, dynamic> json) {
    throw UnimplementedError('fromJson is not implemented');
  }
  Map<String, dynamic> toJson(E entity) {
    throw UnimplementedError('toJson is not implemented');
  }
}
