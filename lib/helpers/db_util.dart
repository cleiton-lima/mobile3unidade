import 'package:sqflite/sqflite.dart' as sql;
import 'package:path/path.dart' as path;

class DbUtil {

  // Abre a conexão com o banco e cria as tabelas se não existirem
  static Future<sql.Database> openDatabaseConnection() async {
    final databasePath = await sql.getDatabasesPath();
    final pathToDatabase = path.join(databasePath, 'ponto_app.db');

    return sql.openDatabase(
      pathToDatabase,
      version: 1,
      onCreate: (db, version) async {
        // --- 1. Tabela Empresa ---
        await db.execute('''
          CREATE TABLE Empresa (
            id_empresa INTEGER PRIMARY KEY AUTOINCREMENT,
            nome TEXT NOT NULL,
            latitude REAL NOT NULL,
            longitude REAL NOT NULL,
            raio_geofence INTEGER NOT NULL
          )
        ''');

        // --- 2. Tabela Usuario ---
        await db.execute('''
          CREATE TABLE Usuario (
            id_usuario INTEGER PRIMARY KEY AUTOINCREMENT,
            id_empresa INTEGER,
            matricula TEXT NOT NULL UNIQUE,
            nome TEXT NOT NULL,
            email TEXT NOT NULL UNIQUE,
            senha_hash TEXT NOT NULL,
            saldo_banco_horas TEXT DEFAULT '00:00:00',
            FOREIGN KEY (id_empresa) REFERENCES Empresa(id_empresa)
          )
        ''');

        // --- 3. Tabela Jornada_Trabalho ---
        await db.execute('''
          CREATE TABLE Jornada_Trabalho (
            id_jornada INTEGER PRIMARY KEY AUTOINCREMENT,
            id_usuario INTEGER,
            dia_semana TEXT NOT NULL,
            horas_previstas TEXT NOT NULL DEFAULT '08:00:00',
            entrada_prevista TEXT NOT NULL DEFAULT '08:00:00',
            saida_intervalo_prevista TEXT NOT NULL DEFAULT '12:00:00',
            volta_intervalo_prevista TEXT NOT NULL DEFAULT '13:00:00',
            saida_prevista TEXT NOT NULL DEFAULT '17:00:00',
            ativa INTEGER DEFAULT 1,
            FOREIGN KEY (id_usuario) REFERENCES Usuario(id_usuario)
          )
        ''');

        // --- 4. Tabela Feriado ---
        await db.execute('''
          CREATE TABLE Feriado (
            id_feriado INTEGER PRIMARY KEY AUTOINCREMENT,
            data_feriado TEXT NOT NULL UNIQUE,
            nome TEXT NOT NULL,
            horas_compensadas TEXT DEFAULT '08:00:00'
          )
        ''');

        // --- 5. Tabela Abono (Atestados) ---
        await db.execute('''
          CREATE TABLE Abono (
            id_abono INTEGER PRIMARY KEY AUTOINCREMENT,
            id_usuario INTEGER,
            id_empresa INTEGER,
            data_solicitacao TEXT NOT NULL,
            data_inicio_abono TEXT NOT NULL,
            data_fim_abono TEXT NOT NULL,
            horas_cobertas TEXT DEFAULT '08:00:00',
            motivo TEXT NOT NULL,
            mensagem TEXT NULL,
            caminho_anexo TEXT NULL,
            status TEXT DEFAULT 'PENDENTE',
            FOREIGN KEY (id_usuario) REFERENCES Usuario(id_usuario),
            FOREIGN KEY (id_empresa) REFERENCES Empresa(id_empresa)
          )
        ''');

        // --- 6. Tabela Ponto (Registros) ---
        await db.execute('''
          CREATE TABLE Ponto (
            id_ponto INTEGER PRIMARY KEY AUTOINCREMENT,
            id_usuario INTEGER,
            id_empresa INTEGER,
            data_hora TEXT NOT NULL,
            tipo TEXT NOT NULL,
            latitude_reg REAL NULL,
            longitude_reg REAL NULL,
            sincronizado INTEGER DEFAULT 0,
            log_detalhes TEXT NULL,
            FOREIGN KEY (id_usuario) REFERENCES Usuario(id_usuario),
            FOREIGN KEY (id_empresa) REFERENCES Empresa(id_empresa)
          )
        ''');
      },
    );
  }

  // Método genérico para INSERIR dados
  static Future<void> insert(String table, Map<String, Object> data) async {
    final db = await DbUtil.openDatabaseConnection();
    await db.insert(
      table,
      data,
      conflictAlgorithm: sql.ConflictAlgorithm.replace,
    );
  }

  // Método genérico para BUSCAR dados
  static Future<List<Map<String, dynamic>>> getData(String table) async {
    final db = await DbUtil.openDatabaseConnection();
    return db.query(table);
  }

  // Método opcional para deletar (útil para testes)
  static Future<void> delete(String table, String where, List<dynamic> args) async {
    final db = await DbUtil.openDatabaseConnection();
    await db.delete(table, where: where, whereArgs: args);
  }
}