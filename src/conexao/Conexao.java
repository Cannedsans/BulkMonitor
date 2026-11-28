/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package conexao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

/**
 *
 * @author joaof
 */
public class Conexao {

    /**
     * Método estático para obter uma conexão ativa com o banco de dados.
     * As credenciais são lidas do arquivo .env (ou variáveis de ambiente do sistema).
     *
     * @return Connection objeto de conexão JDBC
     * @throws SQLException se houver falha ao conectar
     */
    public static Connection conectar() throws SQLException {
        String url = Env.require("DB_URL");
        String usuario = Env.require("DB_USER");
        String senha = Env.require("DB_PASSWORD");

        return DriverManager.getConnection(url, usuario, senha);
    }

    /**
     * Método principal apenas para testar a execução direta da consulta no console.
     */
    public static void main(String[] args) {
        String sql = "SELECT cliente, idade, imc, `ultima avaliação`, objetivo FROM vw_clientes";

        // Tenta abrir a conexão usando o método auxiliar e executa a query
        try (Connection conexao = conectar();
             PreparedStatement pstmt = conexao.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {

            System.out.println("--- Resultados da view vw_clientes ---");

            while (rs.next()) {
                String cliente = rs.getString("cliente");
                int idade = rs.getInt("idade");
                double imc = rs.getDouble("imc");
                String ultimaAvaliacao = rs.getString("ultima avaliação");
                String objetivo = rs.getString("objetivo");

                System.out.printf("Cliente: %s | Idade: %d | IMC: %.2f | Última Avaliação: %s | Objetivo: %s%n",
                        cliente, idade, imc, ultimaAvaliacao, objetivo);
            }

        } catch (SQLException e) {
            System.err.println("Erro ao conectar ou executar a consulta no banco de dados:");
            e.printStackTrace();
        }
    }
}