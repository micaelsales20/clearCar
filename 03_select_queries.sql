SELECT * FROM usuario;

SELECT u.nome, v.modelo, a.data_horario
FROM agendamento a
JOIN usuario u ON a.id_usuario = u.id_usuario
JOIN veiculo v ON a.id_veiculo = v.id_veiculo;

SELECT nome, email FROM usuario WHERE tipo_usuario='lavajato';

SELECT * FROM agendamento ORDER BY data_horario DESC LIMIT 5;
