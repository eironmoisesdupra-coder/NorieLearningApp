import '../domain/science_extension.dart';
import 'biology_extensions.dart';
import 'chemistry_extensions.dart';
import 'earth_extensions.dart';
import 'physics_extensions.dart';

const scienceExtensions = <String, ScienceExtension>{
  ...chemistryExtensions,
  ...biologyExtensions,
  ...physicsExtensions,
  ...earthExtensions,
};
