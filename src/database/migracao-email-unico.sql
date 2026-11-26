USE aquatech;

-- Antes de aplicar a restrição, confira e resolva manualmente os emails repetidos:
-- SELECT email, COUNT(*) AS quantidade
-- FROM usuario
-- GROUP BY email
-- HAVING COUNT(*) > 1;
--
-- Confira também valores vazios ou nulos:
-- SELECT id, email FROM usuario WHERE email IS NULL OR TRIM(email) = '';

ALTER TABLE usuario
	MODIFY email VARCHAR(50) NOT NULL,
	ADD CONSTRAINT uq_usuario_email UNIQUE (email);
