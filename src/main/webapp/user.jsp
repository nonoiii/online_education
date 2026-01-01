<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>用户详情 | 用户管理系统</title>

    <!-- 引入 Font Awesome 图标库 -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <style>
        :root {
            --primary: #6366f1;
            --primary-light: #818cf8;
            --secondary: #8b5cf6;
            --success: #10b981;
            --info: #3b82f6;
            --warning: #f59e0b;
            --danger: #ef4444;
            --light: #f8fafc;
            --dark: #1e293b;
            --gray: #64748b;
            --gray-light: #e2e8f0;
            --shadow: 0 10px 25px -5px rgba(0, 0, 0, 0.1), 0 10px 10px -5px rgba(0, 0, 0, 0.04);
            --shadow-hover: 0 20px 40px -10px rgba(0, 0, 0, 0.2), 0 10px 10px -5px rgba(0, 0, 0, 0.1);
            --radius: 16px;
            --transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', -apple-system, BlinkMacSystemFont, 'Segoe UI', 'Microsoft YaHei', sans-serif;
            background: linear-gradient(135deg, #f5f7fa 0%, #e4e8f0 100%);
            color: var(--dark);
            line-height: 1.6;
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }

        .container {
            width: 100%;
            max-width: 1000px;
            margin: 0 auto;
        }

        .header {
            text-align: center;
            margin-bottom: 40px;
            position: relative;
        }

        .header h1 {
            color: var(--dark);
            font-size: 2.8rem;
            font-weight: 800;
            margin-bottom: 12px;
            background: linear-gradient(135deg, var(--primary) 0%, var(--secondary) 100%);
            -webkit-background-clip: text;
            background-clip: text;
            -webkit-text-fill-color: transparent;
            position: relative;
            display: inline-block;
        }

        .header h1::after {
            content: '';
            position: absolute;
            bottom: -8px;
            left: 50%;
            transform: translateX(-50%);
            width: 100px;
            height: 4px;
            background: linear-gradient(135deg, var(--primary) 0%, var(--secondary) 100%);
            border-radius: 2px;
        }

        .header p {
            color: var(--gray);
            font-size: 1.1rem;
            max-width: 600px;
            margin: 0 auto;
        }

        .user-card {
            background: white;
            border-radius: var(--radius);
            box-shadow: var(--shadow);
            padding: 50px 40px 40px;
            margin-bottom: 40px;
            transition: var(--transition);
            position: relative;
            overflow: hidden;
        }

        .user-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 6px;
            background: linear-gradient(90deg, var(--primary), var(--secondary), var(--info));
        }

        .user-card:hover {
            transform: translateY(-8px);
            box-shadow: var(--shadow-hover);
        }

        .user-header {
            display: flex;
            align-items: center;
            margin-bottom: 40px;
            padding-bottom: 30px;
            border-bottom: 1px solid var(--gray-light);
        }

        .avatar-container {
            position: relative;
            margin-right: 30px;
        }

        .avatar {
            width: 120px;
            height: 120px;
            border-radius: 50%;
            background: linear-gradient(135deg, var(--primary) 0%, var(--secondary) 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 3rem;
            box-shadow: 0 10px 20px rgba(99, 102, 241, 0.3);
            position: relative;
            z-index: 1;
            transition: var(--transition);
        }

        .avatar:hover {
            transform: scale(1.05);
        }

        .avatar-ring {
            position: absolute;
            width: 130px;
            height: 130px;
            border-radius: 50%;
            top: -5px;
            left: -5px;
            border: 2px dashed var(--primary-light);
            animation: rotate 20s linear infinite;
        }

        @keyframes rotate {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(360deg); }
        }

        .user-info {
            flex: 1;
        }

        .user-name {
            font-size: 2.2rem;
            font-weight: 700;
            color: var(--dark);
            margin-bottom: 8px;
        }

        .user-id {
            color: var(--gray);
            font-size: 1rem;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .user-id i {
            color: var(--primary);
        }

        .user-details {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(320px, 1fr));
            gap: 30px;
        }

        .detail-card {
            background: var(--light);
            border-radius: 12px;
            padding: 25px;
            transition: var(--transition);
            border: 1px solid transparent;
            position: relative;
            overflow: hidden;
        }

        .detail-card:hover {
            transform: translateY(-5px);
            border-color: var(--gray-light);
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.06);
        }

        .detail-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 5px;
            height: 100%;
            background: linear-gradient(to bottom, var(--primary), var(--secondary));
        }

        .detail-header {
            display: flex;
            align-items: center;
            margin-bottom: 20px;
        }

        .detail-icon {
            width: 60px;
            height: 60px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-right: 20px;
            font-size: 1.5rem;
            color: white;
        }

        .icon-username {
            background: linear-gradient(135deg, #9b59b6, #8e44ad);
        }

        .icon-password {
            background: linear-gradient(135deg, #3498db, #2980b9);
        }

        .icon-email {
            background: linear-gradient(135deg, #2ecc71, #27ae60);
        }

        .icon-empty {
            background: linear-gradient(135deg, #f1c40f, #f39c12);
        }

        .detail-title h3 {
            color: var(--dark);
            font-size: 1.1rem;
            font-weight: 600;
            margin-bottom: 5px;
        }

        .detail-title p {
            color: var(--gray);
            font-size: 0.9rem;
        }

        .detail-value {
            color: var(--dark);
            font-size: 1.4rem;
            font-weight: 600;
            padding: 12px 0;
            word-break: break-all;
        }

        .empty-value {
            color: var(--gray);
            font-style: italic;
            font-weight: normal;
        }

        .action-buttons {
            display: flex;
            justify-content: center;
            gap: 20px;
            margin-top: 50px;
        }

        .btn {
            padding: 16px 34px;
            border-radius: 12px;
            font-weight: 600;
            font-size: 1.1rem;
            cursor: pointer;
            transition: var(--transition);
            border: none;
            display: flex;
            align-items: center;
            gap: 12px;
            min-width: 180px;
            justify-content: center;
        }

        .btn-primary {
            background: linear-gradient(135deg, var(--primary) 0%, var(--secondary) 100%);
            color: white;
            box-shadow: 0 6px 15px rgba(99, 102, 241, 0.3);
        }

        .btn-secondary {
            background: white;
            color: var(--gray);
            border: 1px solid var(--gray-light);
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.05);
        }

        .btn:hover {
            transform: translateY(-4px);
            box-shadow: 0 12px 25px rgba(0, 0, 0, 0.15);
        }

        .btn-primary:hover {
            box-shadow: 0 12px 25px rgba(99, 102, 241, 0.4);
        }

        .btn-secondary:hover {
            background: var(--light);
        }

        .footer {
            text-align: center;
            margin-top: 40px;
            color: var(--gray);
            font-size: 0.9rem;
        }

        .time-display {
            display: inline-block;
            background: white;
            padding: 8px 16px;
            border-radius: 8px;
            margin-top: 8px;
            font-weight: 600;
            color: var(--primary);
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.05);
        }

        /* 徽章样式 */
        .user-status {
            display: inline-flex;
            align-items: center;
            background: linear-gradient(135deg, #10b981, #059669);
            color: white;
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 0.8rem;
            font-weight: 600;
            margin-left: 15px;
            gap: 5px;
        }

        /* 响应式设计 */
        @media (max-width: 900px) {
            .user-details {
                grid-template-columns: 1fr;
            }
        }

        @media (max-width: 768px) {
            .header h1 {
                font-size: 2.2rem;
            }

            .user-header {
                flex-direction: column;
                text-align: center;
            }

            .avatar-container {
                margin-right: 0;
                margin-bottom: 20px;
            }

            .user-name {
                font-size: 1.8rem;
            }

            .user-card {
                padding: 30px 25px;
            }

            .action-buttons {
                flex-direction: column;
                align-items: center;
            }

            .btn {
                width: 100%;
                max-width: 300px;
            }
        }

        @media (max-width: 480px) {
            body {
                padding: 15px;
            }

            .header h1 {
                font-size: 1.8rem;
            }

            .avatar {
                width: 100px;
                height: 100px;
                font-size: 2.5rem;
            }

            .avatar-ring {
                width: 110px;
                height: 110px;
            }

            .detail-header {
                flex-direction: column;
                text-align: center;
            }

            .detail-icon {
                margin-right: 0;
                margin-bottom: 15px;
            }

            .detail-value {
                font-size: 1.2rem;
            }
        }

        /* 动画效果 */
        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .user-card {
            animation: fadeInUp 0.6s ease-out;
        }

        .detail-card:nth-child(1) { animation-delay: 0.1s; }
        .detail-card:nth-child(2) { animation-delay: 0.2s; }
        .detail-card:nth-child(3) { animation-delay: 0.3s; }
        .detail-card:nth-child(4) { animation-delay: 0.4s; }
    </style>

    <!-- 引入 Inter 字体 -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
</head>
<body>
<div class="container">
    <div class="header">
        <h1><i class="fas fa-user-circle"></i> 用户详情</h1>
        <p>查看用户详细信息与个人资料</p>
    </div>

    <div class="user-card">
        <div class="user-header">
            <div class="avatar-container">
                <div class="avatar">
                    <i class="fas fa-user"></i>
                </div>
                <div class="avatar-ring"></div>
            </div>
            <div class="user-info">
                <div class="user-name">${user.username}</div>
                <div class="user-id">
                    <i class="fas fa-id-card"></i>
                    <span>用户ID: ${user.id != null ? user.id : "N/A"}</span>
                    <span class="user-status">
                            <i class="fas fa-check-circle"></i>
                            活跃用户
                        </span>
                </div>
            </div>
        </div>

        <div class="user-details">
            <div class="detail-card">
                <div class="detail-header">
                    <div class="detail-icon icon-username">
                        <i class="fas fa-user-tag"></i>
                    </div>
                    <div class="detail-title">
                        <h3>用户名</h3>
                        <p>用户的唯一标识名称</p>
                    </div>
                </div>
                <div class="detail-value" id="username-value">${user.username}</div>
            </div>

            <div class="detail-card">
                <div class="detail-header">
                    <div class="detail-icon icon-password" id="password-toggle">
                        <i class="fas fa-lock"></i>
                    </div>
                    <div class="detail-title">
                        <h3>密码</h3>
                        <p>点击图标显示/隐藏密码</p>
                    </div>
                </div>
                <div class="detail-value" id="password-value">
                    ${user.password != null && !user.password.isEmpty() ? "••••••••" : "<span class='empty-value'>未设置密码</span>"}
                </div>
            </div>

            <div class="detail-card">
                <div class="detail-header">
                    <div class="detail-icon icon-email">
                        <i class="fas fa-envelope"></i>
                    </div>
                    <div class="detail-title">
                        <h3>邮箱地址</h3>
                        <p>用户的联系邮箱</p>
                    </div>
                </div>
                <div class="detail-value">
                    ${user.email != null && !user.email.isEmpty() ? user.email : "<span class='empty-value'>未提供邮箱</span>"}
                </div>
            </div>

            <div class="detail-card">
                <div class="detail-header">
                    <div class="detail-icon icon-empty">
                        <i class="fas fa-info-circle"></i>
                    </div>
                    <div class="detail-title">
                        <h3>账户状态</h3>
                        <p>用户账户相关信息</p>
                    </div>
                </div>
                <div class="detail-value empty-value">
                    <div style="display: flex; align-items: center; gap: 10px;">
                        <span style="display: inline-block; width: 10px; height: 10px; background: #10b981; border-radius: 50%;"></span>
                        账户状态正常
                    </div>
                    <div style="font-size: 0.9rem; margin-top: 8px; color: #64748b;">
                        <i class="far fa-calendar-alt"></i> 注册时间: 2025-12-28
                    </div>
                </div>
            </div>
        </div>

        <div class="action-buttons">
            <button class="btn btn-primary" onclick="window.location.href='edit-user.jsp'">
                <i class="fas fa-edit"></i> 编辑用户信息
            </button>
            <button class="btn btn-secondary" onclick="window.history.back()">
                <i class="fas fa-arrow-left"></i> 返回用户列表
            </button>
            <button class="btn btn-secondary" id="printBtn">
                <i class="fas fa-print"></i> 打印详情
            </button>
        </div>
    </div>

    <div class="footer">
        <p>用户管理系统 &copy; 2025</p>
        <div class="time-display">
            <i class="far fa-clock"></i>
            <span id="currentTime"></span>
        </div>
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
        const timeStr = now.toLocaleTimeString('zh-CN', {
            hour: '2-digit',
            minute: '2-digit',
            second: '2-digit'
        });
        document.getElementById('currentTime').textContent = `${dateStr} ${timeStr}`;
    }

    // 页面加载时更新时间
    document.addEventListener('DOMContentLoaded', function() {
        updateTime();
        // 每秒更新时间
        setInterval(updateTime, 1000);

        // 密码显示/隐藏功能
        const passwordToggle = document.getElementById('password-toggle');
        const passwordValue = document.getElementById('password-value');
        const originalPassword = '${user.password}';

        if (passwordToggle && originalPassword && originalPassword.trim() !== '') {
            let isPasswordVisible = false;

            passwordToggle.addEventListener('click', function() {
                isPasswordVisible = !isPasswordVisible;
                const icon = this.querySelector('i');

                if (isPasswordVisible) {
                    passwordValue.textContent = originalPassword;
                    icon.className = 'fas fa-eye-slash';
                    passwordValue.style.color = '#ef4444';
                    passwordValue.style.fontFamily = "'Courier New', monospace";
                } else {
                    passwordValue.textContent = '••••••••';
                    icon.className = 'fas fa-eye';
                    passwordValue.style.color = '';
                    passwordValue.style.fontFamily = '';
                }
            });

            // 添加提示
            passwordToggle.title = "点击显示/隐藏密码";
            passwordToggle.style.cursor = "pointer";

            // 添加悬停效果
            passwordToggle.addEventListener('mouseenter', function() {
                this.style.transform = 'scale(1.1)';
            });

            passwordToggle.addEventListener('mouseleave', function() {
                this.style.transform = 'scale(1)';
            });
        }

        // 打印功能
        document.getElementById('printBtn').addEventListener('click', function() {
            const originalTitle = document.title;
            document.title = `用户详情 - ${document.querySelector('.user-name').textContent}`;
            window.print();
            document.title = originalTitle;
        });

        // 为详情卡片添加悬停效果
        const detailCards = document.querySelectorAll('.detail-card');
        detailCards.forEach(card => {
            card.addEventListener('mouseenter', function() {
                const icon = this.querySelector('.detail-icon');
                icon.style.transform = 'scale(1.1) rotate(5deg)';
            });

            card.addEventListener('mouseleave', function() {
                const icon = this.querySelector('.detail-icon');
                icon.style.transform = 'scale(1) rotate(0)';
            });
        });

        // 添加进入动画
        const elements = document.querySelectorAll('.detail-card, .user-header, .action-buttons');
        elements.forEach((el, index) => {
            el.style.animation = `fadeInUp 0.6s ease-out ${index * 0.1}s both`;
        });
    });
</script>
</body>
</html>