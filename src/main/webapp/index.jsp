<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>用户管理 | 在线教育平台</title>

    <!-- 引入 Font Awesome 图标库 -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <style>
        :root {
            --primary: #4f46e5;
            --primary-light: #818cf8;
            --primary-dark: #3730a3;
            --secondary: #10b981;
            --danger: #ef4444;
            --warning: #f59e0b;
            --light: #f8fafc;
            --dark: #1e293b;
            --gray: #64748b;
            --gray-light: #e2e8f0;
            --border: #d1d5db;
            --shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -1px rgba(0, 0, 0, 0.06);
            --shadow-hover: 0 10px 15px -3px rgba(0, 0, 0, 0.1), 0 4px 6px -2px rgba(0, 0, 0, 0.05);
            --radius: 12px;
            --transition: all 0.3s ease;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
            background: linear-gradient(135deg, #f5f7fa 0%, #e4e8f0 100%);
            color: var(--dark);
            line-height: 1.6;
            min-height: 100vh;
        }

        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 30px 20px;
        }

        /* 头部样式 */
        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 40px;
            padding-bottom: 20px;
            border-bottom: 1px solid var(--gray-light);
        }

        .header-content h1 {
            font-size: 2.5rem;
            font-weight: 800;
            color: var(--dark);
            background: linear-gradient(135deg, var(--primary) 0%, var(--primary-dark) 100%);
            -webkit-background-clip: text;
            background-clip: text;
            -webkit-text-fill-color: transparent;
            margin-bottom: 8px;
        }

        .header-content p {
            color: var(--gray);
            font-size: 1.1rem;
        }

        .header-stats {
            display: flex;
            gap: 20px;
        }

        .stat-card {
            background: white;
            padding: 20px;
            border-radius: var(--radius);
            box-shadow: var(--shadow);
            min-width: 150px;
            text-align: center;
            transition: var(--transition);
        }

        .stat-card:hover {
            transform: translateY(-5px);
            box-shadow: var(--shadow-hover);
        }

        .stat-value {
            font-size: 2.2rem;
            font-weight: 700;
            color: var(--primary);
            margin-bottom: 5px;
        }

        .stat-label {
            font-size: 0.9rem;
            color: var(--gray);
            font-weight: 500;
        }

        /* 工具栏样式 */
        .toolbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
            flex-wrap: wrap;
            gap: 20px;
        }

        .search-box {
            flex: 1;
            max-width: 400px;
            position: relative;
        }

        .search-box input {
            width: 100%;
            padding: 14px 20px 14px 50px;
            border: 2px solid var(--gray-light);
            border-radius: 50px;
            font-size: 1rem;
            background: white;
            transition: var(--transition);
        }

        .search-box input:focus {
            outline: none;
            border-color: var(--primary);
            box-shadow: 0 0 0 3px rgba(79, 70, 229, 0.1);
        }

        .search-box i {
            position: absolute;
            left: 20px;
            top: 50%;
            transform: translateY(-50%);
            color: var(--gray);
        }

        .actions {
            display: flex;
            gap: 15px;
        }

        .btn {
            padding: 12px 24px;
            border-radius: 8px;
            font-weight: 600;
            font-size: 1rem;
            cursor: pointer;
            transition: var(--transition);
            border: none;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .btn-primary {
            background: linear-gradient(135deg, var(--primary) 0%, var(--primary-dark) 100%);
            color: white;
        }

        .btn-secondary {
            background: white;
            color: var(--gray);
            border: 1px solid var(--border);
        }

        .btn-success {
            background: linear-gradient(135deg, var(--secondary) 0%, #059669 100%);
            color: white;
        }

        .btn:hover {
            transform: translateY(-2px);
            box-shadow: var(--shadow-hover);
        }

        /* 表格样式 */
        .table-container {
            background: white;
            border-radius: var(--radius);
            box-shadow: var(--shadow);
            overflow: hidden;
            margin-bottom: 40px;
        }

        .table-header {
            padding: 20px 30px;
            border-bottom: 1px solid var(--gray-light);
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .table-header h2 {
            font-size: 1.3rem;
            font-weight: 600;
            color: var(--dark);
        }

        .table-wrapper {
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0;
        }

        thead {
            background: linear-gradient(135deg, var(--light) 0%, #f1f5f9 100%);
        }

        th {
            padding: 18px 20px;
            text-align: left;
            font-weight: 600;
            color: var(--dark);
            border-bottom: 2px solid var(--gray-light);
            font-size: 0.95rem;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        td {
            padding: 20px;
            border-bottom: 1px solid var(--gray-light);
            vertical-align: middle;
        }

        tbody tr {
            transition: var(--transition);
        }

        tbody tr:hover {
            background-color: rgba(79, 70, 229, 0.04);
        }

        /* 用户信息样式 */
        .user-cell {
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .user-avatar {
            width: 45px;
            height: 45px;
            border-radius: 50%;
            background: linear-gradient(135deg, var(--primary) 0%, var(--primary-light) 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-weight: 600;
            font-size: 1.2rem;
        }

        .user-info h4 {
            font-weight: 600;
            color: var(--dark);
            margin-bottom: 4px;
        }

        .user-info p {
            font-size: 0.85rem;
            color: var(--gray);
        }

        /* 状态标签样式 */
        .status-badge {
            display: inline-block;
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 0.85rem;
            font-weight: 600;
        }

        .status-active {
            background-color: rgba(16, 185, 129, 0.1);
            color: #047857;
        }

        .status-inactive {
            background-color: rgba(239, 68, 68, 0.1);
            color: #b91c1c;
        }

        /* 操作按钮样式 */
        .action-buttons {
            display: flex;
            gap: 10px;
        }

        .btn-icon {
            width: 40px;
            height: 40px;
            border-radius: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
            background: var(--light);
            color: var(--gray);
            border: none;
            cursor: pointer;
            transition: var(--transition);
        }

        .btn-icon:hover {
            background: var(--primary);
            color: white;
            transform: translateY(-2px);
        }

        .btn-view {
            color: var(--primary);
        }

        .btn-edit {
            color: var(--secondary);
        }

        .btn-delete {
            color: var(--danger);
        }

        /* 分页样式 */
        .pagination {
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 10px;
            margin-top: 30px;
        }

        .page-link {
            width: 40px;
            height: 40px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 8px;
            background: white;
            color: var(--dark);
            font-weight: 600;
            text-decoration: none;
            transition: var(--transition);
            border: 1px solid var(--gray-light);
        }

        .page-link:hover, .page-link.active {
            background: var(--primary);
            color: white;
            border-color: var(--primary);
        }

        .page-link.disabled {
            opacity: 0.5;
            cursor: not-allowed;
        }

        /* 底部样式 */
        .footer {
            text-align: center;
            padding: 20px;
            color: var(--gray);
            font-size: 0.9rem;
            border-top: 1px solid var(--gray-light);
            margin-top: 40px;
        }

        /* 响应式设计 */
        @media (max-width: 992px) {
            .header {
                flex-direction: column;
                align-items: flex-start;
                gap: 20px;
            }

            .header-stats {
                width: 100%;
                justify-content: center;
            }
        }

        @media (max-width: 768px) {
            .header-content h1 {
                font-size: 2rem;
            }

            .stat-card {
                min-width: 120px;
                padding: 15px;
            }

            .stat-value {
                font-size: 1.8rem;
            }

            .toolbar {
                flex-direction: column;
                align-items: stretch;
            }

            .search-box {
                max-width: 100%;
            }

            .actions {
                justify-content: center;
            }

            td, th {
                padding: 15px 10px;
            }
        }

        @media (max-width: 576px) {
            .container {
                padding: 20px 15px;
            }

            .header-stats {
                flex-wrap: wrap;
            }

            .action-buttons {
                flex-direction: column;
            }

            .btn-icon {
                width: 100%;
            }
        }

        /* 动画效果 */
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .table-container {
            animation: fadeIn 0.6s ease-out;
        }

        tbody tr {
            animation: fadeIn 0.4s ease-out;
        }

        tbody tr:nth-child(1) { animation-delay: 0.1s; }
        tbody tr:nth-child(2) { animation-delay: 0.2s; }
        tbody tr:nth-child(3) { animation-delay: 0.3s; }

        /* 加载动画 */
        .loading {
            display: none;
            text-align: center;
            padding: 40px;
            color: var(--gray);
        }

        .loading i {
            font-size: 2rem;
            margin-bottom: 15px;
            color: var(--primary);
        }
    </style>

    <!-- 引入 Inter 字体 -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
</head>
<body>
<div class="container">
    <!-- 头部区域 -->
    <div class="header">
        <div class="header-content">
            <h1><i class="fas fa-users-cog"></i> 用户管理</h1>
            <p>管理系统中的所有用户账户，查看、编辑和管理用户信息</p>
        </div>

        <div class="header-stats">
            <div class="stat-card">
                <div class="stat-value">3</div>
                <div class="stat-label">总用户数</div>
            </div>
            <div class="stat-card">
                <div class="stat-value">3</div>
                <div class="stat-label">活跃用户</div>
            </div>
            <div class="stat-card">
                <div class="stat-value">0</div>
                <div class="stat-label">在线用户</div>
            </div>
        </div>
    </div>

    <!-- 工具栏 -->
    <div class="toolbar">
        <div class="search-box">
            <i class="fas fa-search"></i>
            <input type="text" id="searchInput" placeholder="搜索用户名、邮箱或ID...">
        </div>

        <div class="actions">
            <button class="btn btn-secondary">
                <i class="fas fa-filter"></i> 筛选
            </button>
            <button class="btn btn-success">
                <i class="fas fa-plus"></i> 添加用户
            </button>
            <button class="btn btn-primary" id="refreshBtn">
                <i class="fas fa-sync-alt"></i> 刷新
            </button>
        </div>
    </div>

    <!-- 用户列表表格 -->
    <div class="table-container">
        <div class="table-header">
            <h2><i class="fas fa-list"></i> 用户列表</h2>
            <div class="table-actions">
                <span class="status-badge status-active">全部用户</span>
            </div>
        </div>

        <div class="table-wrapper">
            <table>
                <thead>
                <tr>
                    <th style="width: 10%;">ID</th>
                    <th style="width: 30%;">用户信息</th>
                    <th style="width: 20%;">状态</th>
                    <th style="width: 20%;">最后活跃</th>
                    <th style="width: 20%;">操作</th>
                </tr>
                </thead>
                <tbody>
                <!-- 用户1 -->
                <tr>
                    <td>1</td>
                    <td>
                        <div class="user-cell">
                            <div class="user-avatar">张</div>
                            <div class="user-info">
                                <h4>张三</h4>
                                <p>zhangsan@example.com</p>
                            </div>
                        </div>
                    </td>
                    <td>
                        <span class="status-badge status-active">活跃</span>
                    </td>
                    <td>今天 10:30</td>
                    <td>
                        <div class="action-buttons">
                            <a href="http://localhost:8080/OnlineEducationPlatform_war/user/1" class="btn-icon btn-view" title="查看详情">
                                <i class="fas fa-eye"></i>
                            </a>
                            <button class="btn-icon btn-edit" title="编辑用户">
                                <i class="fas fa-edit"></i>
                            </button>
                            <button class="btn-icon btn-delete" title="删除用户">
                                <i class="fas fa-trash"></i>
                            </button>
                        </div>
                    </td>
                </tr>

                <!-- 用户2 -->
                <tr>
                    <td>2</td>
                    <td>
                        <div class="user-cell">
                            <div class="user-avatar" style="background: linear-gradient(135deg, #10b981 0%, #059669 100%);">李</div>
                            <div class="user-info">
                                <h4>李四</h4>
                                <p>lisi@example.com</p>
                            </div>
                        </div>
                    </td>
                    <td>
                        <span class="status-badge status-active">活跃</span>
                    </td>
                    <td>昨天 14:20</td>
                    <td>
                        <div class="action-buttons">
                            <a href="http://localhost:8080/OnlineEducationPlatform_war/user/2" class="btn-icon btn-view" title="查看详情">
                                <i class="fas fa-eye"></i>
                            </a>
                            <button class="btn-icon btn-edit" title="编辑用户">
                                <i class="fas fa-edit"></i>
                            </button>
                            <button class="btn-icon btn-delete" title="删除用户">
                                <i class="fas fa-trash"></i>
                            </button>
                        </div>
                    </td>
                </tr>

                <!-- 用户3 -->
                <tr>
                    <td>3</td>
                    <td>
                        <div class="user-cell">
                            <div class="user-avatar" style="background: linear-gradient(135deg, #8b5cf6 0%, #7c3aed 100%);">王</div>
                            <div class="user-info">
                                <h4>王五</h4>
                                <p>wangwu@example.com</p>
                            </div>
                        </div>
                    </td>
                    <td>
                        <span class="status-badge status-inactive">未激活</span>
                    </td>
                    <td>2025-12-25</td>
                    <td>
                        <div class="action-buttons">
                            <a href="http://localhost:8080/OnlineEducationPlatform_war/user/3" class="btn-icon btn-view" title="查看详情">
                                <i class="fas fa-eye"></i>
                            </a>
                            <button class="btn-icon btn-edit" title="编辑用户">
                                <i class="fas fa-edit"></i>
                            </button>
                            <button class="btn-icon btn-delete" title="删除用户">
                                <i class="fas fa-trash"></i>
                            </button>
                        </div>
                    </td>
                </tr>
                </tbody>
            </table>
        </div>

        <!-- 加载指示器 -->
        <div class="loading" id="loadingIndicator">
            <i class="fas fa-spinner fa-spin"></i>
            <p>正在加载用户数据...</p>
        </div>
    </div>

    <!-- 分页 -->
    <div class="pagination">
        <a href="#" class="page-link disabled">
            <i class="fas fa-chevron-left"></i>
        </a>
        <a href="#" class="page-link active">1</a>
        <a href="#" class="page-link">2</a>
        <a href="#" class="page-link">3</a>
        <a href="#" class="page-link">
            <i class="fas fa-chevron-right"></i>
        </a>
    </div>

    <!-- 底部 -->
    <div class="footer">
        <p>在线教育平台用户管理系统 &copy; 2025 | 当前时间: <span id="currentTime"></span></p>
    </div>
</div>

<script>
    // 更新时间显示
    function updateTime() {
        const now = new Date();
        const dateStr = now.toLocaleDateString('zh-CN', {
            year: 'numeric',
            month: 'long',
            day: 'numeric',
            weekday: 'long'
        });
        const timeStr = now.toLocaleTimeString('zh-CN');
        document.getElementById('currentTime').textContent = `${dateStr} ${timeStr}`;
    }

    // 页面加载时执行
    document.addEventListener('DOMContentLoaded', function() {
        updateTime();
        setInterval(updateTime, 1000);

        // 搜索功能
        const searchInput = document.getElementById('searchInput');
        const tableRows = document.querySelectorAll('tbody tr');

        searchInput.addEventListener('input', function() {
            const searchTerm = this.value.toLowerCase();

            tableRows.forEach(row => {
                const text = row.textContent.toLowerCase();
                row.style.display = text.includes(searchTerm) ? '' : 'none';
            });
        });

        // 刷新按钮功能
        const refreshBtn = document.getElementById('refreshBtn');
        const loadingIndicator = document.getElementById('loadingIndicator');

        refreshBtn.addEventListener('click', function() {
            // 显示加载动画
            loadingIndicator.style.display = 'block';

            // 模拟API调用延迟
            setTimeout(() => {
                loadingIndicator.style.display = 'none';

                // 显示刷新成功的提示
                showToast('用户列表已刷新', 'success');
            }, 800);
        });

        // 删除按钮功能
        const deleteButtons = document.querySelectorAll('.btn-delete');
        deleteButtons.forEach(button => {
            button.addEventListener('click', function() {
                const userName = this.closest('tr').querySelector('.user-info h4').textContent;

                if (confirm(`确定要删除用户 "${userName}" 吗？此操作不可撤销。`)) {
                    // 模拟删除操作
                    this.closest('tr').style.opacity = '0.5';
                    this.closest('tr').style.pointerEvents = 'none';

                    setTimeout(() => {
                        this.closest('tr').remove();
                        showToast(`用户 "${userName}" 已删除`, 'danger');
                    }, 500);
                }
            });
        });

        // 编辑按钮功能
        const editButtons = document.querySelectorAll('.btn-edit');
        editButtons.forEach(button => {
            button.addEventListener('click', function() {
                const userId = this.closest('tr').querySelector('td:first-child').textContent;
                const userName = this.closest('tr').querySelector('.user-info h4').textContent;

                showToast(`正在编辑用户: ${userName} (ID: ${userId})`, 'info');
            });
        });

        // 添加用户按钮功能
        const addUserBtn = document.querySelector('.btn-success');
        addUserBtn.addEventListener('click', function() {
            showToast('正在打开添加用户表单...', 'success');
            // 这里可以跳转到添加用户页面
            // window.location.href = 'add-user.jsp';
        });

        // 显示提示消息
        function showToast(message, type) {
            // 移除现有的toast
            const existingToast = document.getElementById('customToast');
            if (existingToast) existingToast.remove();

            // 创建toast元素
            const toast = document.createElement('div');
            toast.id = 'customToast';
            toast.innerHTML = `
                    <div style="
                        position: fixed;
                        top: 20px;
                        right: 20px;
                        background: white;
                        padding: 15px 20px;
                        border-radius: 8px;
                        box-shadow: 0 4px 12px rgba(0,0,0,0.15);
                        display: flex;
                        align-items: center;
                        gap: 10px;
                        z-index: 1000;
                        animation: slideIn 0.3s ease-out;
                        border-left: 4px solid ${type === 'success' ? '#10b981' : type === 'danger' ? '#ef4444' : '#3b82f6'};
                    ">
                        <i class="fas fa-${type === 'success' ? 'check-circle' : type === 'danger' ? 'exclamation-circle' : 'info-circle'}"
                           style="color: ${type === 'success' ? '#10b981' : type === 'danger' ? '#ef4444' : '#3b82f6'}"></i>
                        <span>${message}</span>
                    </div>
                `;

            document.body.appendChild(toast);

            // 3秒后自动移除
            setTimeout(() => {
                if (toast.parentNode) {
                    toast.style.animation = 'slideOut 0.3s ease-out';
                    setTimeout(() => toast.remove(), 300);
                }
            }, 3000);
        }

        // 添加动画样式
        const style = document.createElement('style');
        style.textContent = `
                @keyframes slideIn {
                    from { transform: translateX(100%); opacity: 0; }
                    to { transform: translateX(0); opacity: 1; }
                }
                @keyframes slideOut {
                    from { transform: translateX(0); opacity: 1; }
                    to { transform: translateX(100%); opacity: 0; }
                }
            `;
        document.head.appendChild(style);
    });
</script>
</body>
</html>