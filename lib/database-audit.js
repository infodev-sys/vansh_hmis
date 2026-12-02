// Compare expected SQL model metadata against information_schema.
export function auditSchema(models, columns, caseInsensitiveTables = false) {
  const tableKey = name => caseInsensitiveTables ? name.toLowerCase() : name;
  const actual = new Map();
  for (const row of columns) {
    const key = tableKey(row.tableName);
    if (!actual.has(key)) actual.set(key, new Set());
    actual.get(key).add(row.columnName.toLowerCase());
  }
  const missingTables = [], missingColumns = [];
  for (const model of models) {
    const table = model.dbName || model.name;
    const fields = actual.get(tableKey(table));
    if (!fields) { missingTables.push(table); continue; }
    for (const field of model.fields.filter(f=>['scalar','enum','unsupported'].includes(f.kind))) {
      const column = field.dbName || field.name;
      if (!fields.has(column.toLowerCase())) missingColumns.push(`${table}.${column}`);
    }
  }
  return {expectedTables: models.length, missingTables:missingTables.sort(), missingColumns:missingColumns.sort()};
}
