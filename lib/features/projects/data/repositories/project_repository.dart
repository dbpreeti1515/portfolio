import 'package:flutter/foundation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/models/project_model.dart';

class ProjectRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String _collection = 'projects';

  /// Fetch all projects
  Future<List<ProjectModel>> getProjects() async {
    try {
      final snapshot = await _firestore.collection(_collection).get();
      return snapshot.docs.map((doc) {
        final data = doc.data();
        data['id'] = doc.id;
        return ProjectModel.fromJson(data);
      }).toList();
    } catch (e) {
      // Fallback to dummy data if Firebase is not configured or errors out
      debugPrint("Error fetching projects: $e. Falling back to dummy data.");
      return dummyProjects;
    }
  }

  /// Add a new project
  Future<void> addProject(ProjectModel project) async {
    try {
      await _firestore.collection(_collection).add(project.toJson());
    } catch (e) {
      debugPrint("Error adding project: $e");
      // Fallback handling, usually you would throw here for the UI to catch
    }
  }

  /// Update an existing project
  Future<void> updateProject(ProjectModel project) async {
    try {
      await _firestore.collection(_collection).doc(project.id).update(project.toJson());
    } catch (e) {
      debugPrint("Error updating project: $e");
    }
  }

  /// Delete a project
  Future<void> deleteProject(String id) async {
    try {
      await _firestore.collection(_collection).doc(id).delete();
    } catch (e) {
      debugPrint("Error deleting project: $e");
    }
  }
}

