<template>
  <PageWrapper class="premium-page-container">
    <div class="premium-page-inner">
      <div class="page-luxury-header">
        <div class="header-title-zone">
          <span class="main-title">会员管理</span>
          <span class="sub-title">MEMBER MANAGEMENT SYSTEM</span>
        </div>
        <div class="header-decor-line"></div>
      </div>

      <div class="luxury-search-card">
        <MoneyRR :money-crud="moneyCrud" class="custom-money-rr">
          <el-input
              v-model="moneyCrud.query.code"
              placeholder="会员号"
              class="luxury-search-input"
              @keyup.enter.native="moneyCrud.doQuery"
          />
          <el-input
              v-model="moneyCrud.query.name"
              placeholder="会员名称"
              class="luxury-search-input"
              @keyup.enter.native="moneyCrud.doQuery"
          />
          <el-input
              v-model="moneyCrud.query.phone"
              placeholder="手机号码"
              class="luxury-search-input"
              @keyup.enter.native="moneyCrud.doQuery"
          />
          <el-select
              v-model="moneyCrud.query.type"
              clearable
              placeholder="会员类型"
              class="luxury-search-select"
              @change="moneyCrud.doQuery"
          >
            <el-option
                v-for="item in dict.memberType"
                :key="item.value"
                :label="item.desc"
                :value="item.value"
            />
          </el-select>
        </MoneyRR>
      </div>

      <div class="luxury-table-card">
        <div class="action-bar-wrapper">
          <MoneyCUD :money-crud="moneyCrud" class="custom-money-cud" />
        </div>

        <div class="table-render-zone">
          <MoneyCrudTable :money-crud="moneyCrud" class="custom-crud-table">
            <template #address="{scope}">
              <span class="geo-address-text">
                <i class="ti ti-map-pin" style="color: #0284c7; margin-right: 4px;"></i>
                {{ scope.row.province + scope.row.city + scope.row.district + scope.row.address }}
              </span>
            </template>
            <template #type="{scope}">
              <span class="member-badge" :class="scope.row.type?.toLowerCase() || 'default'">
                {{ dict.memberTypeKv[scope.row.type] || '普通会员' }}
              </span>
            </template>
            <template #opt="{scope}">
              <div class="table-opt-actions">
                <MoneyUD :money-crud="moneyCrud" :scope="scope" class="custom-money-ud" />
              </div>
            </template>
          </MoneyCrudTable>
        </div>
      </div>

      <MoneyForm :money-crud="moneyCrud" :rules="rules" class="premium-form-dialog">
        <el-form-item label="会员名称" prop="name" class="premium-form-item">
          <el-input v-model.trim="moneyCrud.form.name" placeholder="请输入会员真实姓名" />
        </el-form-item>
        <el-form-item label="会员类型" prop="type" class="premium-form-item">
          <el-select v-model="moneyCrud.form.type" placeholder="请选择会员类型" class="w-full">
            <el-option
                v-for="item in dict.memberType"
                :key="item.value"
                :label="item.desc"
                :value="item.value"
            />
          </el-select>
        </el-form-item>
        <el-form-item label="手机号" prop="phone" class="premium-form-item">
          <el-input v-model="moneyCrud.form.phone" placeholder="请输入11位手机号码" />
        </el-form-item>

        <el-form-item label="账户余额(抵用券)" prop="coupon" class="premium-form-item">
          <ComputeInput v-model="moneyCrud.form.coupon" />
        </el-form-item>
        <el-form-item label="地址" class="premium-form-item">
          <PcdLinkage
              :province="moneyCrud.form.province"
              :city="moneyCrud.form.city"
              :district="moneyCrud.form.district"
              @change="pcdChange"
              class="w-full custom-pcd"
          />
        </el-form-item>
        <el-form-item label="详细地址" prop="address" class="premium-form-item">
          <el-input v-model.trim="moneyCrud.form.address" type="textarea" :rows="3" maxlength="250" show-word-limit placeholder="请输入街道、楼栋号等详细信息" />
        </el-form-item>
        <el-form-item label="备注" class="premium-form-item">
          <el-input v-model.trim="moneyCrud.form.remark" type="textarea" :rows="2" maxlength="250" show-word-limit placeholder="如有特殊护理偏好可在此备注" />
        </el-form-item>
      </MoneyForm>
    </div>
  </PageWrapper>
</template>

<script setup>
import PageWrapper from "@/components/PageWrapper.vue";
import MoneyCrud from '@/components/crud/MoneyCrud.js'
import MoneyCrudTable from "@/components/crud/MoneyCrudTable.vue";
import MoneyRR from "@/components/crud/MoneyRR.vue";
import MoneyCUD from "@/components/crud/MoneyCUD.vue";
import MoneyUD from "@/components/crud/MoneyUD.vue";
import MoneyForm from "@/components/crud/MoneyForm.vue";
import PcdLinkage from "@/components/PcdLinkage.vue";
import ComputeInput from "@/components/ComputeInput.vue";

import { ref } from "vue";
import { useUserStore } from "@/store/index.js";
import memberApi from "@/api/ums/member.js";
import dictApi from "@/api/system/dict.js";

const userStore = useUserStore()
const columns = [
  { prop: 'code', label: '会员号', show: false },
  { prop: 'name', label: '会员名称' },
  { prop: 'type', label: '会员类型' },
  { prop: 'phone', label: '手机号码' },
  { prop: 'coupon', label: '账户余额(抵用券)' },
  { prop: 'consumeAmount', label: '总消费金额', sortable: 'custom' },
  { prop: 'consumeCoupon', label: '消费抵用券' },
  { prop: 'consumeTimes', label: '消费次数', sortable: 'custom' },
  { prop: 'cancelTimes', label: '取消订单次数', show: false },
  { prop: 'address', label: '地址' },
  { prop: 'remark', label: '备注', show: false },
  {
    prop: 'opt',
    label: '操作',
    width: 140,
    align: 'center',
    fixed: 'right',
    showOverflowTooltip: false,
    isMoneyUD: true
  },
]
const rules = {
  name: [
    { required: true, message: '请输入会员名称' }
  ],
  type: [
    { required: true, message: '请选择会员类型' }
  ],
  phone: [
    { required: true, message: '请输入手机号' },
    { pattern: /^1([38][0-9]|4[014-9]|[59][0-35-9]|6[2567]|7[0-8])\d{8}$/, message: '格式错误' }
  ],
  accBalance: [
    { required: true, message: '请输入充值金额', trigger: 'change' },
    { pattern: /^(0|[1-9]\d*)(\.\d+)?$/, message: '仅支持0和正数' }
  ],
  coupon: [
    { required: true, message: '请输入抵用券', trigger: 'change' },
    { pattern: /^(0|[1-9]\d*)(\.\d+)?$/, message: '仅支持0和正数' }
  ]
}

const moneyCrud = ref(new MoneyCrud({
  columns,
  crudMethod: memberApi,
  optShow: {
    checkbox: userStore.hasPermission(['umsMember:edit', 'umsMember:del']),
    add: userStore.hasPermission('umsMember:add'),
    edit: userStore.hasPermission('umsMember:edit'),
    del: userStore.hasPermission('umsMember:del')
  },
  defaultForm: {
    type: 'MEMBER',
    coupon: 0,
    province: '福建省',
    city: '泉州市',
    district: '南安'
  }
}))

const dict = ref([])
moneyCrud.value.init(moneyCrud, async () => {
  dict.value = await dictApi.loadDict(["memberType"])
})

function pcdChange(province, city, district) {
  moneyCrud.value.form.province = province
  moneyCrud.value.form.city = city
  moneyCrud.value.form.district = district
}
</script>

<style scoped>
/* 整个页面的高端底色与间距 */
.premium-page-container {
  background-color: #f4f8fa !important;
  min-height: 100vh;
}

.premium-page-inner {
  padding: 24px;
  display: flex;
  flex-direction: column;
  gap: 20px;
}

/* 优雅顶栏标题 */
.page-luxury-header {
  display: flex;
  flex-direction: column;
  gap: 4px;
  margin-bottom: 4px;
}
.main-title {
  font-size: 20px;
  font-weight: 500;
  color: #0f172a;
  letter-spacing: 1px;
}
.sub-title {
  font-size: 10px;
  color: #94a3b8;
  letter-spacing: 2px;
}
.header-decor-line {
  width: 40px;
  height: 3px;
  background: linear-gradient(90deg, #1D9E75, rgba(29, 158, 117, 0));
  border-radius: 2px;
  margin-top: 4px;
}

/* 模块一：轻奢搜索卡片 */
.luxury-search-card {
  background: rgba(255, 255, 255, 0.85);
  border: 1px solid rgba(255, 255, 255, 0.9);
  border-radius: 18px;
  padding: 20px 24px;
  box-shadow: 0 10px 30px rgba(29, 158, 117, 0.03), 0 1px 3px rgba(0, 0, 0, 0.01);
  backdrop-filter: blur(15px);
}

/* 深度订制搜索栏内部的输入框和下拉框组件 */
.luxury-search-input,
.luxury-search-select {
  margin-right: 12px;
  margin-bottom: 8px;
}

.luxury-search-input :deep(.el-input__wrapper),
.luxury-search-select :deep(.el-input__wrapper) {
  background: rgba(248, 250, 252, 0.8) !important;
  border: 1px solid #e2e8f0 !important;
  border-radius: 10px !important;
  box-shadow: none !important;
  transition: all 0.3s ease;
}

.luxury-search-input :deep(.el-input__wrapper:hover),
.luxury-search-select :deep(.el-input__wrapper:hover) {
  border-color: #cbd5e1 !important;
  background: #fff !important;
}

.luxury-search-input :deep(.el-input__wrapper:focus-within),
.luxury-search-select :deep(.el-input__wrapper:focus-within) {
  border-color: #1D9E75 !important;
  background: #fff !important;
  box-shadow: 0 0 0 3px rgba(29, 158, 117, 0.08) !important;
}

/* 覆写搜索栏自带的搜索/重置按钮设计 */
.custom-money-rr :deep(.el-button) {
  border-radius: 10px !important;
  padding: 8px 18px !important;
  font-weight: 500 !important;
  transition: all 0.3s ease;
  font-size: 14px !important;
}

/* 搜索按钮 - 使用优雅的绿色渐变 */
.custom-money-rr :deep(.el-button--success) {
  background: linear-gradient(135deg, #1D9E75 0%, #0F6E56 100%) !important;
  border: none !important;
  color: #ffffff !important;
  box-shadow: 0 4px 12px rgba(29, 158, 117, 0.2);
}

.custom-money-rr :deep(.el-button--success:hover) {
  background: linear-gradient(135deg, #2DB88A 0%, #1D9E75 100%) !important;
  box-shadow: 0 6px 16px rgba(29, 158, 117, 0.3);
  transform: translateY(-1px);
}

.custom-money-rr :deep(.el-button--success:active) {
  transform: translateY(0);
}

/* 重置按钮 - 使用灰色边框风格 */
.custom-money-rr :deep(.el-button--warning) {
  background: #ffffff !important;
  border: 1px solid #d1d5db !important;
  color: #6b7280 !important;
}

.custom-money-rr :deep(.el-button--warning:hover) {
  background: #f9fafb !important;
  border-color: #9ca3af !important;
  color: #374151 !important;
}

.custom-money-rr :deep(.el-button--warning:active) {
  background: #f3f4f6 !important;
}

/* 模块二：高级数据与操作卡片 */
.luxury-table-card {
  background: #ffffff;
  border: 1px solid #e2e8f0;
  border-radius: 20px;
  padding: 24px;
  box-shadow: 0 15px 35px rgba(0, 0, 0, 0.02);
}

/* 操作行包装器结构优化 */
.action-bar-wrapper {
  margin-bottom: 20px;
  padding-bottom: 16px;
  border-bottom: 1px solid #f1f5f9;
}

/* 订制功能按钮组 (新增、修改、删除) */
.custom-money-cud :deep(.el-button) {
  border-radius: 10px !important;
  font-weight: 500 !important;
  padding: 9px 20px !important;
  transition: all 0.2s ease;
}

/* 新增按钮 - 使用浅绿色背景 */
.custom-money-cud :deep(.el-button--primary) {
  background: #e6f7f1 !important;
  border: 1px solid #b8e0d2 !important;
  color: #1D9E75 !important;
}

.custom-money-cud :deep(.el-button--primary:hover) {
  background: #1D9E75 !important;
  border-color: #1D9E75 !important;
  color: #ffffff !important;
  transform: translateY(-1px);
  box-shadow: 0 4px 12px rgba(29, 158, 117, 0.2);
}

/* 修改按钮 - 保持浅绿色 */
.custom-money-cud :deep(.el-button--success) {
  background: #f0fdf4 !important;
  border: 0.5px solid #bbf7d0 !important;
  color: #16a34a !important;
}
.custom-money-cud :deep(.el-button--success:hover) {
  background: #dcfce7 !important;
}

/* 删除按钮 - 保持浅红色 */
.custom-money-cud :deep(.el-button--danger) {
  background: #fff5f5 !important;
  border: 0.5px solid #fee2e2 !important;
  color: #dc2626 !important;
}
.custom-money-cud :deep(.el-button--danger:hover) {
  background: #fee2e2 !important;
}

.custom-money-cud :deep(.el-button--success:hover) {
  background: #dcfce7 !important;
}
.custom-money-cud :deep(.el-button--danger) {
  background: #fff5f5 !important;
  border: 1px solid #fee2e2 !important;
  color: #dc2626 !important;
}
.custom-money-cud :deep(.el-button--danger:hover) {
  background: #fee2e2 !important;
}

/* 表格全局高端化覆写 */
.table-render-zone :deep(.el-table) {
  --el-table-border-color: #f1f5f9;
  --el-table-header-bg-color: #f8fafc;
  border-radius: 12px;
  overflow: hidden;
}

.table-render-zone :deep(.el-table__header-grid) th {
  color: #475569 !important;
  font-weight: 600 !important;
  height: 48px;
}

.table-render-zone :deep(.el-table__row) {
  height: 52px;
  transition: background-color 0.2s ease;
}
.table-render-zone :deep(.el-table__row:hover > td.el-table__cell) {
  background-color: #f6fdf9 !important;
}

/* 表格内部精细化状态徽章 */
.member-badge {
  display: inline-block;
  padding: 4px 10px;
  border-radius: 6px;
  font-size: 12px;
  font-weight: 500;
  background-color: #f1f5f9;
  color: #64748b;
}
.member-badge.member {
  background-color: #e6f7f1;
  color: #0F6E56;
}

.geo-address-text {
  color: #475569;
  font-size: 13px;
}

/* 操作列动作区 */
.table-opt-actions {
  display: flex;
  justify-content: center;
  align-items: center;
}

/* 覆写表格内独立行操作按钮 (编辑/删除小图标) */
.custom-money-ud :deep(.el-button) {
  padding: 6px !important;
  border-radius: 8px !important;
  transition: all 0.2s ease;
}
.custom-money-ud :deep(.el-button--primary) {
  background: #e6f7f1 !important;
  border: 1px solid #b8e0d2 !important;
  color: #1D9E75 !important;
}
.custom-money-ud :deep(.el-button--primary:hover) {
  background: #1D9E75 !important;
  color: #ffffff !important;
}
.custom-money-ud :deep(.el-button--danger) {
  background: #fff5f5 !important;
  border: 1px solid #fee2e2 !important;
  color: #e11d48 !important;
}
.custom-money-ud :deep(.el-button--danger:hover) {
  background: #e11d48 !important;
  color: #ffffff !important;
}

/* 分页组件重绘 */
.table-render-zone :deep(.el-pagination) {
  margin-top: 24px;
  justify-content: flex-end;
}
.table-render-zone :deep(.el-pager li.is-active) {
  background-color: #1D9E75 !important;
  border-radius: 8px;
  color: #fff !important;
  font-weight: 600;
}
.table-render-zone :deep(.el-pager li:hover) {
  color: #1D9E75 !important;
}

/* 抽屉/弹窗表单高级定制 */
.premium-form-dialog :deep(.el-dialog),
.premium-form-dialog :deep(.el-drawer) {
  border-radius: 24px;
  box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.15);
}

.premium-form-item :deep(.el-form-item__label) {
  font-weight: 500;
  color: #334155;
  margin-bottom: 4px;
}

.premium-form-item :deep(.el-input__wrapper),
.premium-form-item :deep(.el-textarea__inner) {
  border-radius: 12px !important;
  background-color: #f8fafc;
  border: 1px solid #e2e8f0;
  box-shadow: none !important;
  transition: all 0.3s;
}

.premium-form-item :deep(.el-input__wrapper:hover),
.premium-form-item :deep(.el-textarea__inner:hover) {
  border-color: #cbd5e1;
}

.premium-form-item :deep(.el-input__wrapper:focus-within),
.premium-form-item :deep(.el-textarea__inner:focus) {
  border-color: #1D9E75 !important;
  background-color: #fff;
  box-shadow: 0 0 0 4px rgba(29, 158, 117, 0.1) !important;
}

.custom-pcd :deep(.el-select__wrapper) {
  border-radius: 12px !important;
  background-color: #f8fafc;
}
</style>
