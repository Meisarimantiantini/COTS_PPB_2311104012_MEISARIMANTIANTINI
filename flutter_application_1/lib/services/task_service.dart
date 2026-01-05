import '../config/supabase_config.dart';

class TaskService {
  final client = SupabaseConfig.client;

  Future<List<dynamic>> getTasks({String? status}) async {
    var query = client.from('tasks').select();
    if (status != null) {
      query = query.eq('status', status);
    }
    return await query;
  }

  Future<void> addTask(Map<String, dynamic> data) async {
    await client.from('tasks').insert(data);
  }

  Future<void> updateTask(int id, Map<String, dynamic> data) async {
    await client.from('tasks').update(data).eq('id', id);
  }
}
