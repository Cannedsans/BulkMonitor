package conexao;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public final class Env {

    private static final Map<String, String> VALUES = new HashMap<>();
    private static boolean loaded = false;

    private Env() {
    }

    public static synchronized void load() {
        if (loaded) {
            return;
        }

        Path path = Paths.get(".env");
        if (Files.exists(path)) {
            try {
                List<String> lines = Files.readAllLines(path);
                for (String rawLine : lines) {
                    parseLine(rawLine);
                }
            } catch (IOException e) {
                throw new RuntimeException("Erro ao ler o arquivo .env: " + path.toAbsolutePath(), e);
            }
        }

        loaded = true;
    }

    public static String get(String key) {
        load();

        if (VALUES.containsKey(key)) {
            return VALUES.get(key);
        }

        return System.getenv(key);
    }

    public static String require(String key) {
        String value = get(key);
        if (value == null) {
            throw new IllegalStateException(
                    "Variável de ambiente obrigatória ausente: " + key
                    + ". Defina no arquivo .env ou no ambiente do sistema.");
        }
        return value;
    }

    private static void parseLine(String rawLine) {
        if (rawLine == null) {
            return;
        }

        String line = rawLine.trim();
        if (line.isEmpty() || line.startsWith("#")) {
            return;
        }

        if (line.startsWith("export ")) {
            line = line.substring(7).trim();
        }

        int separator = line.indexOf('=');
        if (separator <= 0) {
            return;
        }

        String key = line.substring(0, separator).trim();
        String value = line.substring(separator + 1).trim();
        value = stripQuotes(value);

        if (!key.isEmpty()) {
            VALUES.put(key, value);
        }
    }

    private static String stripQuotes(String value) {
        if (value.length() >= 2) {
            char first = value.charAt(0);
            char last = value.charAt(value.length() - 1);
            if ((first == '"' && last == '"') || (first == '\'' && last == '\'')) {
                return value.substring(1, value.length() - 1);
            }
        }
        return value;
    }
}
