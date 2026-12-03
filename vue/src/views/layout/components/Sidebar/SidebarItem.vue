<template>
  <div v-if="mode !== 'hidden'">
    <!-- wrapper：没有标题的包装路由（如 '/'），自己不占一行，子项平铺到当前层级 -->
    <template v-if="mode === 'wrapper'">
      <SidebarItem v-for="child in visibleChildren"
                   :key="child.path"
                   :item="child"
                   :base-path="selfPath"
      />
    </template>

    <!-- single：没有子项，渲染成一项可点击的菜单 -->
    <el-menu-item v-else-if="mode === 'single'" :index="selfPath">
      <svg-icon :icon-class="item.meta?.icon" style="margin-right: 10px"/>
      <template #title>
        <span style="margin-left: 2px">{{ item.meta?.title }}</span>
      </template>
    </el-menu-item>

    <!-- sub：有标题且有子项，渲染成可展开的折叠菜单 -->
    <el-sub-menu v-else :index="selfPath" teleported>
      <template #title>
        <svg-icon :icon-class="item.meta?.icon" style="margin-right: 10px"/>
        <span style="margin-left: 2px">{{ item.meta?.title }}</span>
      </template>
      <SidebarItem v-for="child in visibleChildren"
                   :key="child.path"
                   :item="child"
                   :base-path="selfPath"
      />
    </el-sub-menu>
  </div>
</template>

<script setup>
import {computed} from "vue";
import SvgIcon from "@/components/SvgIcon/index.vue";

const props = defineProps({
  // 这一项的数据
  item: {
    type: Object,
    required: true
  },
  // 父级的完整路径，用来拼出完整地址
  basePath: {
    type: String,
    default: ''
  }
})

// hidden 可能写在最外层，也可能写在 meta 里
const isHidden = (item) => item.hidden || item.meta?.hidden

// 拼接路径：子路径以 / 开头时是绝对路径，直接用它
// ('', 'index') => '/index'，('/system', 'user') => '/system/user'，('/system', '/user') => '/user'
const joinPath = (parent, own) => {
  if (own.startsWith('/')) return own.replace(/\/+$/, '') || '/'
  return (parent + '/' + own).replace(/\/+/g, '/').replace(/\/$/, '')
}

// 当前这一项的完整路径，同时也是它所有子项的父路径
const selfPath = computed(() => joinPath(props.basePath, props.item.path))

// 需要显示出来的子项（排除 hidden 的）
const visibleChildren = computed(() => (props.item.children || []).filter(child => !isHidden(child)))

// 没有 meta.title 说明它只是个包装路由（如后端给一级 C 菜单拼的 '/'），自己不显示
const isWrapper = computed(() => !props.item.meta?.title && visibleChildren.value.length > 0)

// 没有子项 → 自己就是一项
const isSingle = computed(() => visibleChildren.value.length === 0)

// 最终用哪种方式渲染：hidden / wrapper / single / sub
const mode = computed(() => {
  if (isHidden(props.item)) return 'hidden'
  if (isWrapper.value) return 'wrapper'
  if (isSingle.value) return 'single'
  return 'sub'
})
</script>
