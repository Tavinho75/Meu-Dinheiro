var database = require("../database/config");

function buscarPorUsuario(usuarioId) {
  var instrucaoSql = `SELECT * FROM aquario WHERE fk_usuario = ${usuarioId}`;
  return database.executar(instrucaoSql);
}

function cadastrar(usuarioId, descricao) {
  var instrucaoSql = `
    INSERT INTO aquario (descricao, fk_usuario)
    VALUES ('${descricao}', ${usuarioId})
  `;
  return database.executar(instrucaoSql);
}

module.exports = {
  buscarPorUsuario,
  cadastrar
};
