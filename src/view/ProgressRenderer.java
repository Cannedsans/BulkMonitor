package view;

import java.awt.Component;
import javax.swing.JProgressBar;
import javax.swing.JTable;
import javax.swing.table.TableCellRenderer;

public class ProgressRenderer extends JProgressBar implements TableCellRenderer {

    public ProgressRenderer() {
        super(0, 100);
        setStringPainted(true); // Exibe o texto da porcentagem dentro da barra
    }

    @Override
    public Component getTableCellRendererComponent(JTable table, Object value, 
            boolean isSelected, boolean hasFocus, int row, int column) {
        
        if (value instanceof Number) {
            double restante = ((Number) value).doubleValue();
            
            // Converte o percentual restante para percentual concluído (0 a 100)
            double concluido = 100.0 - restante;
            if (concluido < 0) concluido = 0;
            if (concluido > 100) concluido = 100;
            
            int progressoInt = (int) Math.round(concluido);
            setValue(progressoInt);
            setString(progressoInt + "% concluído");
        } else {
            setValue(0);
            setString("0%");
        }
        
        return this;
    }
}