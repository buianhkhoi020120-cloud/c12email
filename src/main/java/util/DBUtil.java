package util;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

public class DBUtil {
    private static final EntityManagerFactory emf = Persistence.createEntityManagerFactory("emailListPU");
    public static EntityManagerFactory getEmFactory() {
        return emf;
    }
}
