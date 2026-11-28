/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Main.java to edit this template
 */
package bulkmonitor;

import javax.swing.SwingUtilities;
import view.TelaLogin;
/**
 *
 * @author joaof
 */
public class BulkMonitor {

    /**
     * @param args the command line arguments
     */
    public static void main(String[] args) {
        // Inicializa a interface gráfica de forma segura para a Thread do Swing
        SwingUtilities.invokeLater(() -> {
            new TelaLogin().setVisible(true);
        });
    }
    
}