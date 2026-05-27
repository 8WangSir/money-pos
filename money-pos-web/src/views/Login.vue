
<template>
  <div class="login-wrapper">
    <div class="bg-glow bg-glow-1"></div>
    <div class="bg-glow bg-glow-2"></div>
    <div class="bg-glow bg-glow-3"></div>

    <div class="login-main-container">
      <div class="login-left">
        <div class="login-form-card">
          <div class="brand-header">
            <h1 class="brand-title">幕 涵 美 业</h1>
            <p class="brand-subtitle">M U H A N  B E A U T Y</p>
          </div>

          <div class="tab-container">
            <button
                type="button"
                class="tab-btn"
                :class="{ active: loginType === 'account' }"
                @click="loginType = 'account'"
            >
              账户登录
            </button>
            <button
                type="button"
                class="tab-btn"
                :class="{ active: loginType === 'phone' }"
                @click="loginType = 'phone'"
            >
              手机登录
            </button>
          </div>

          <el-form
              ref="loginFormRef"
              :model="loginForm"
              :rules="rules"
              class="premium-form"
              @keydown.enter="login"
          >
            <div class="form-item-group">
              <label class="form-label">用户 / USERNAME</label>
              <el-input
                  v-model="loginForm.username"
                  placeholder="请输入账号"
                  class="luxury-input"
              >
                <template #prefix>
                  <i class="ti ti-user input-icon"></i>
                </template>
              </el-input>
            </div>

            <div class="form-item-group">
              <label class="form-label">密码 / PASSWORD</label>
              <div class="password-input-wrapper">
                <el-input
                    v-model="loginForm.password"
                    placeholder="请输入密码"
                    :type="showPassword ? 'text' : 'password'"
                    class="luxury-input"
                >
                  <template #prefix>
                    <i class="ti ti-lock input-icon"></i>
                  </template>
                </el-input>
                <button
                    type="button"
                    class="toggle-password-btn"
                    @click.prevent="showPassword = !showPassword"
                >
                  <i :class="showPassword ? 'ti ti-eye-off' : 'ti ti-eye'"></i>
                </button>
              </div>
            </div>

            <div class="form-actions">
              <label class="remember-checkbox">
                <el-checkbox v-model="rememberPassword" class="luxury-checkbox" />
                <span>记住密码</span>
              </label>
              <a href="#" class="forgot-password">忘记密码？</a>
            </div>

            <el-button
                type="primary"
                size="large"
                class="login-submit-btn"
                @click="login"
                :loading="loading"
            >
              登 录
            </el-button>
          </el-form>
        </div>
      </div>

      <div class="login-right">
        <div class="art-visual-card">
          <svg viewBox="0 0 400 400" class="illustration-svg">
            <defs>
              <linearGradient id="blueTechGrad" x1="0%" y1="0%" x2="100%" y2="100%">
                <stop offset="0%" stop-color="#38bdf8" />
                <stop offset="50%" stop-color="#bae6fd" />
                <stop offset="100%" stop-color="#0284c7" />
              </linearGradient>
              <linearGradient id="bgDiskGrad" x1="0%" y1="0%" x2="100%" y2="100%">
                <stop offset="0%" stop-color="#0f172a" />
                <stop offset="100%" stop-color="#1e293b" />
              </linearGradient>
            </defs>

            <circle cx="200" cy="200" r="170" fill="url(#bgDiskGrad)" class="pulse-disk" />
            <circle cx="200" cy="200" r="165" fill="none" stroke="url(#blueTechGrad)" stroke-width="1.5" opacity="0.4" stroke-dasharray="5,5" class="rotate-ring" />

            <path d="M 70 200 A 130 130 0 1 1 330 200" fill="none" stroke="url(#blueTechGrad)" stroke-width="2" opacity="0.5" class="orbit-line-1" />
            <path d="M 80 200 A 120 120 0 1 0 320 200" fill="none" stroke="#ffffff" stroke-width="1" opacity="0.2" class="orbit-line-2" />

            <g class="floating-logo" transform="translate(130, 135) scale(0.75)">
              <path d="M 90 180 C 40 130 40 70 90 30 C 140 70 140 130 90 180 Z" fill="url(#blueTechGrad)" opacity="0.3"/>
              <path d="M 75 175 C 10 140 -10 80 30 50 C 60 80 70 130 75 175 Z" fill="url(#blueTechGrad)" opacity="0.5"/>
              <path d="M 105 175 C 170 140 190 80 150 50 C 120 80 110 130 105 175 Z" fill="url(#blueTechGrad)" opacity="0.5"/>
              <path d="M 90 180 C 60 140 60 90 90 60 C 120 90 120 140 90 180 Z" fill="url(#blueTechGrad)" opacity="0.9"/>
              <circle cx="90" cy="120" r="5" fill="#ffffff" filter="blur(1px)"/>
            </g>

            <g class="sparkles">
              <circle cx="300" cy="110" r="3" fill="#38bdf8" opacity="0.8" />
              <circle cx="100" cy="280" r="2" fill="#fff" opacity="0.6" />
              <circle cx="280" cy="270" r="4" fill="#38bdf8" opacity="0.4" />
            </g>
          </svg>
        </div>
      </div>
    </div>

    <div v-if="noProd" class="quick-login-section">
      <div class="quick-login-divider">
        <span>或以员工身份快捷登入</span>
      </div>
      <div class="quick-login-buttons">
        <button
            type="button"
            class="quick-btn super-admin"
            @click="quickLogin('money', '123')"
        >
          <span class="emoji">👑</span>
          <span>超级管理员</span>
        </button>
        <button
            type="button"
            class="quick-btn admin"
            @click="quickLogin('admin', '123456')"
        >
          <span class="emoji">🔧</span>
          <span>系统管理员</span>
        </button>
        <button
            type="button"
            class="quick-btn guest"
            @click="quickLogin('guest', '123456')"
        >
          <span class="emoji">👤</span>
          <span>收银导购员</span>
        </button>
      </div>
    </div>

    <div class="login-footer-info">
      <p>© 2025 幕涌美业收银系统 · MUYONG Tech All Rights Reserved.</p>
    </div>
  </div>
</template>

<script setup>
import { useUserStore } from '@/store';
import { ref } from 'vue';
import { useRouter } from 'vue-router';
import { ElMessage } from 'element-plus';

const noProd = import.meta.env.MODE !== 'production';
const router = useRouter();
const userStore = useUserStore();

const loginFormRef = ref();
const loginType = ref('account');
const loginForm = ref({
  username: '',
  password: '',
});

const rules = {
  username: [{ required: true, message: '请输入用户名', trigger: 'change' }],
  password: [{ required: true, message: '请输入密码', trigger: 'change' }],
};

const loading = ref(false);
const showPassword = ref(false);
const rememberPassword = ref(true);

async function login() {
  const valid = await loginFormRef.value?.validate().catch(() => false);
  if (!valid) return;

  loading.value = true;
  try {
    await userStore.login(loginForm.value);
    await router.push({ path: '/' });
  } catch (error) {
    ElMessage.error('登录失败，请检查账号和密码');
    console.error('登录失败：', error);
  } finally {
    loading.value = false;
  }
}

function quickLogin(username, password) {
  loginForm.value.username = username;
  loginForm.value.password = password;
  setTimeout(login, 100);
}
</script>

<style scoped>
/* 全局深邃科技蓝柔和渐变 */
.login-wrapper {
  min-height: 100vh;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  padding: 40px 20px;
  background: #f4f8fa; /* 极淡的莹蓝白底色 */
  position: relative;
  overflow: hidden;
  font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif;
}

/* 动感微光氛围 */
.bg-glow {
  position: absolute;
  border-radius: 50%;
  filter: blur(120px);
  opacity: 0.35;
  mix-blend-mode: multiply;
  animation: float-glow 15s infinite ease-in-out;
}

.bg-glow-1 {
  top: -10%;
  left: -5%;
  width: 600px;
  height: 600px;
  background: radial-gradient(circle, #e0f2fe 0%, rgba(224,242,254,0) 70%);
}

.bg-glow-2 {
  bottom: -10%;
  right: -5%;
  width: 550px;
  height: 550px;
  background: radial-gradient(circle, #e0e7ff 0%, rgba(224,231,255,0) 70%);
  animation-delay: -5s;
}

.bg-glow-3 {
  top: 30%;
  left: 40%;
  width: 500px;
  height: 500px;
  background: radial-gradient(circle, #e0f2fe 0%, rgba(224,242,254,0) 70%);
  animation-delay: -2s;
}

@keyframes float-glow {
  0%, 100% { transform: translate(0, 0) scale(1); }
  50% { transform: translate(30px, -30px) scale(1.08); }
}

/* 主容器：毛玻璃拟物板 */
.login-main-container {
  width: 100%;
  max-width: 1050px;
  display: grid;
  grid-template-columns: 1.1fr 0.9fr;
  background: rgba(255, 255, 255, 0.8);
  border: 1px solid rgba(255, 255, 255, 0.9);
  border-radius: 32px;
  box-shadow: 0 30px 70px rgba(14, 165, 233, 0.05), 0 10px 30px rgba(0, 0, 0, 0.01);
  backdrop-filter: blur(20px);
  overflow: hidden;
  position: relative;
  z-index: 2;
}

.login-left {
  padding: 60px 70px;
  display: flex;
  flex-direction: column;
  justify-content: center;
}

/* 品牌头部 */
.brand-header {
  margin-bottom: 40px;
}
.brand-title {
  font-size: 40px;
  font-weight: 300;
  color: #0f172a;
  letter-spacing: 6px;
  margin: 0 0 6px 0;
  background: linear-gradient(135deg, #0284c7 0%, #0f172a 100%);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
}
.brand-subtitle {
  font-size: 10px;
  color: #94a3b8;
  letter-spacing: 3px;
  margin: 0;
}

/* 科技流线型 Tab */
.tab-container {
  display: flex;
  gap: 30px;
  margin-bottom: 35px;
  border-bottom: 1px solid #f1f5f9;
}

.tab-btn {
  padding: 10px 0;
  background: transparent;
  border: none;
  border-bottom: 2px solid transparent;
  cursor: pointer;
  font-size: 15px;
  font-weight: 400;
  color: #94a3b8;
  transition: all 0.3s ease;
}

.tab-btn.active {
  color: #0284c7;
  font-weight: 500;
  border-bottom-color: #0284c7;
}

/* 表单输入控件重绘 */
.form-item-group {
  margin-bottom: 26px;
}

.form-label {
  display: block;
  font-size: 11px;
  font-weight: 600;
  color: #64748b;
  margin-bottom: 8px;
  letter-spacing: 1px;
}

.luxury-input :deep(.el-input__wrapper) {
  background: rgba(248, 250, 252, 0.8);
  border: 1px solid #e2e8f0;
  border-radius: 14px;
  padding: 4px 12px;
  box-shadow: none !important;
  transition: all 0.3s ease;
}

.luxury-input :deep(.el-input__wrapper:hover) {
  border-color: #cbd5e1;
  background: #fff;
}

.luxury-input :deep(.el-input__wrapper:focus-within) {
  border-color: #0284c7 !important;
  background: #fff;
  box-shadow: 0 0 0 4px rgba(2, 132, 199, 0.1) !important;
}

.luxury-input :deep(.el-input__inner) {
  height: 42px;
  font-size: 14px;
  color: #334155;
}

.input-icon {
  font-size: 16px;
  color: #94a3b8;
  margin-right: 6px;
}

/* 密码区域 */
.password-input-wrapper {
  position: relative;
  display: flex;
  align-items: center;
}
.password-input-wrapper .luxury-input {
  width: 100%;
}
.toggle-password-btn {
  position: absolute;
  right: 14px;
  background: none;
  border: none;
  cursor: pointer;
  color: #94a3b8;
  font-size: 16px;
  display: flex;
  align-items: center;
  z-index: 10;
}
.toggle-password-btn:hover {
  color: #0284c7;
}

/* 辅助操作 */
.form-actions {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 35px;
  font-size: 13px;
}

.remember-checkbox {
  display: flex;
  align-items: center;
  cursor: pointer;
  color: #64748b;
}

.luxury-checkbox :deep(.el-checkbox__inner) {
  border-radius: 6px;
  border-color: #cbd5e1;
}
.luxury-checkbox :deep(.el-checkbox__inner:hover) {
  border-color: #0284c7;
}
.luxury-checkbox :deep(.el-checkbox__input.is-checked .el-checkbox__inner) {
  background-color: #0284c7;
  border-color: #0284c7;
}

.forgot-password {
  color: #94a3b8;
  text-decoration: none;
  transition: color 0.2s;
}
.forgot-password:hover {
  color: #0284c7;
}

/* 科技极光蓝渐变登录按钮 */
.login-submit-btn {
  width: 100%;
  height: 50px;
  font-size: 15px;
  font-weight: 500;
  letter-spacing: 4px;
  background: linear-gradient(135deg, #38bdf8 0%, #0284c7 100%);
  border: none;
  border-radius: 14px;
  box-shadow: 0 10px 25px rgba(2, 132, 199, 0.2);
  transition: all 0.3s ease;
}

.login-submit-btn:hover {
  background: linear-gradient(135deg, #7dd3fc 0%, #0369a1 100%);
  box-shadow: 0 15px 30px rgba(2, 132, 199, 0.3);
  transform: translateY(-1px);
}

/* 右侧：深奢科幻蓝艺术面板 */
.login-right {
  background: #0f172a; /* 极具质感的深蓝黑底色 */
  padding: 40px;
  display: flex;
  align-items: center;
  justify-content: center;
  position: relative;
}

.art-visual-card {
  width: 100%;
  max-width: 360px;
  aspect-ratio: 1;
}

.illustration-svg {
  width: 100%;
  height: auto;
}

/* SVG 动效 */
.pulse-disk {
  animation: soft-pulse 4s infinite ease-in-out;
}
@keyframes soft-pulse {
  0%, 100% { opacity: 0.9; transform: scale(1); transform-origin: center; }
  50% { opacity: 1; transform: scale(1.02); transform-origin: center; }
}

.rotate-ring {
  animation: rotate-clockwise 40s linear infinite;
  transform-origin: center;
}
@keyframes rotate-clockwise {
  from { transform: rotate(0deg); }
  to { transform: rotate(360deg); }
}

.floating-logo {
  animation: float-logo 5s infinite ease-in-out;
}
@keyframes float-logo {
  0%, 100% { transform: translate(130px, 135px) scale(0.75) translateY(0); }
  50% { transform: translate(130px, 135px) scale(0.75) translateY(-10px); }
}

.orbit-line-1 {
  animation: rotate-clockwise 25s linear infinite;
  transform-origin: center;
}
.orbit-line-2 {
  animation: rotate-clockwise 18s linear infinite reverse;
  transform-origin: center;
}

/* 开发模式快捷登入面板 */
.quick-login-section {
  position: relative;
  z-index: 2;
  margin-top: 40px;
  width: 100%;
  max-width: 1050px;
}

.quick-login-divider {
  text-align: center;
  margin-bottom: 20px;
  font-size: 12px;
  color: #94a3b8;
  position: relative;
  letter-spacing: 1px;
}
.quick-login-divider::before,
.quick-login-divider::after {
  content: '';
  position: absolute;
  top: 50%;
  width: 35%;
  height: 1px;
  background: #e2e8f0;
}
.quick-login-divider::before { left: 0; }
.quick-login-divider::after { right: 0; }

.quick-login-buttons {
  display: flex;
  gap: 20px;
  justify-content: center;
}

.quick-btn {
  display: flex;
  align-items: center;
  gap: 10px;
  padding: 12px 28px;
  border: 1px solid #e2e8f0;
  border-radius: 12px;
  cursor: pointer;
  font-size: 13px;
  font-weight: 400;
  color: #475569;
  background: rgba(255, 255, 255, 0.8);
  box-shadow: 0 4px 10px rgba(0, 0, 0, 0.01);
  transition: all 0.3s ease;
}

.quick-btn:hover {
  transform: translateY(-2px);
  border-color: #0284c7;
  color: #0284c7;
  box-shadow: 0 8px 20px rgba(2, 132, 199, 0.1);
}

/* 底部版权 */
.login-footer-info {
  position: relative;
  z-index: 2;
  margin-top: 40px;
  text-align: center;
  font-size: 12px;
  color: #94a3b8;
  letter-spacing: 0.5px;
}

/* 响应式断点平滑缩减 */
@media (max-width: 900px) {
  .login-main-container {
    grid-template-columns: 1fr;
    max-width: 500px;
  }
  .login-right {
    display: none;
  }
  .login-left {
    padding: 40px 35px;
  }
  .quick-login-buttons {
    flex-direction: column;
    gap: 10px;
  }
  .quick-btn {
    width: 100%;
    justify-content: center;
  }
  .quick-login-divider::before,
  .quick-login-divider::after {
    width: 20%;
  }
}
</style>

