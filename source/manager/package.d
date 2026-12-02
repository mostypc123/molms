module manager;
import std.string : startsWith, replace, strip;
import std.conv : to;
import std.stdio;
import sql = d2sqlite3;
import config;
import logger;
import molmsdb = database;

/**
 * Main entry for the manager console.
 * An administrator can run it on the server with molms-server --manager
 */
void manager(molmsdb.Database db, Log log, Config config) {
  log.info("welcome to the admin console");

  while (true) {
    write("molms # ");
    string command = readln().strip();

    try {
      if (command == "exit") {
        return;
      } else if (command.startsWith("delete course")) {
        auto course = to!long(command.replace("delete course", "").strip());
        log.ok(db.deleteCourse(course) ? "deleted course " ~ to!string(course) : "failed to delete course");
      } else if (command.startsWith("delete user")) {
        auto user = command.replace("delete user", "").strip();
        log.ok(db.deleteUser(user) ? "deleted user " ~ user : "failed to delete user " ~ user);
      }
    } catch (Exception e) {
      log.error(e.msg);
    }
  }
}
