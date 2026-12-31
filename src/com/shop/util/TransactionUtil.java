package com.shop.util;

import java.sql.Connection;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.time.LocalDateTime;

/**
 * JDBC 事务模板
 * 统一处理连接获取、开启事务、提交、异常回滚与资源释放，
 * 供入库、出库等需要多步原子写入的业务复用。
 */
public final class TransactionUtil {

    /** 事务内执行的业务操作 */
    public interface Work<T> {
        T execute(Connection conn) throws Exception;
    }

    private TransactionUtil() {
    }

    /**
     * 在单个 JDBC 事务中执行业务操作。
     * 成功时提交；任何异常均先回滚再原样抛出，由调用方决定提示方式。
     */
    public static <T> T execute(Work<T> work) throws Exception {
        Connection conn = DBUtil.getConnection();
        try {
            // 显式声明读已提交，避免依赖 MySQL 默认隔离级别
            conn.setTransactionIsolation(Connection.TRANSACTION_READ_COMMITTED);
            conn.setAutoCommit(false);
            T result = work.execute(conn);
            conn.commit();
            return result;
        } catch (Exception e) {
            DBUtil.rollbackQuietly(conn);
            throw e;
        } finally {
            try {
                conn.setAutoCommit(true);
            } catch (SQLException ignored) {
            }
            DBUtil.close(null, conn);
        }
    }

    /** 将数据库 Timestamp 安全转换为 LocalDateTime */
    public static LocalDateTime toLocalDateTime(Timestamp ts) {
        return ts == null ? null : ts.toLocalDateTime();
    }
}
