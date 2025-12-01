INSERT INTO usuario (nome,email,senha,tipo_usuario,telefone) VALUES
('João Pereira','joao@gmail.com','123456','comum','11999998888'),
('AutoWash SP','contato@autowash.com','abc123','lavajato','1133224455');

INSERT INTO lava_jato (nome,endereco,telefone,id_usuario) VALUES
('AutoWash SP','Rua A, 100','1133224455',2);

INSERT INTO veiculo (id_usuario,modelo,placa) VALUES
(1,'Fiat Argo','ABC1A23');

INSERT INTO agendamento (id_usuario,id_lava_jato,id_veiculo,data_horario,status) VALUES
(1,1,1,'2025-02-10 10:00:00','pendente');
