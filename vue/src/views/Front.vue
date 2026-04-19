<template>
  <div>
<!--    <div class="front-notice"><el-icon><Bell /></el-icon>公告：{{ data.top }}</div>-->
    <div class="front-header">
      <div class="front-header-left">
        <img src="@/assets/imgs/logo.png" alt="">
        <div class="title">校园食堂在线点餐系统</div>
      </div>
      <div class="front-header-center">
        <el-menu :default-active="router.currentRoute.value.path" router mode="horizontal">
          <el-menu-item index="/front/home">首页</el-menu-item>
          <el-menu-item v-if="data.user && data.user.name && data.user.role === 'STUDENT'" index="/front/dishItem">我的点单</el-menu-item>
          <el-menu-item v-if="data.user && data.user.name && data.user.role === 'STUDENT'" index="/front/orders">我的订单</el-menu-item>
          <el-menu-item index="/front/information">食堂资讯</el-menu-item>
          <el-menu-item v-if="data.user.role === 'STUDENT'" index="/front/feedback">反馈建议</el-menu-item>
          <el-menu-item index="/front/notice">系统公告</el-menu-item>
          <el-menu-item index="/front/aiService">AI客服</el-menu-item>
<!--          <el-menu-item index="/front/person">个人中心</el-menu-item>-->
        </el-menu>
      </div>
      <div style="width: 400px">
        <el-input v-model="data.name" prefix-icon="Search" style="width: 240px; margin-right: 10px" placeholder="请输入菜品名称查询"></el-input>
        <el-button @click="navTo('/front/search?name=' + data.name)">搜索</el-button>
      </div>
      <div class="front-header-right">
        <div v-if="!data.user.id">
          <el-button @click="router.push('/login')">登录</el-button>
          <el-button @click="router.push('/register')">注册</el-button>
        </div>
        <div v-else>
          <el-dropdown style="cursor: pointer; height: 60px; color: white">
            <div style="display: flex; align-items: center">
              <img style="width: 40px; height: 40px; border-radius: 50%;" :src="data.user.avatar" alt="">
              <span style="margin-left: 5px">{{ data.user.name }}</span><el-icon><arrow-down /></el-icon>
            </div>
            <template #dropdown>
              <el-dropdown-menu>
                <el-dropdown-item v-if="data.user.role === 'STUDENT'" @click="$router.push('/front/person')">个人信息</el-dropdown-item>
                <el-dropdown-item v-if="data.user.role === 'STUDENT'" @click="$router.push('/front/praise')">我的点赞</el-dropdown-item>
                <el-dropdown-item v-if="data.user.role === 'STUDENT'" @click="$router.push('/front/collect')">我的收藏</el-dropdown-item>
                <el-dropdown-item v-if="data.user.role === 'STUDENT'" @click="$router.push('/front/myFeedback')">我的反馈</el-dropdown-item>
                <el-dropdown-item v-if="data.user.role === 'STUDENT'" @click="$router.push('/front/history')">浏览历史</el-dropdown-item>
                <el-dropdown-item v-if="data.user.role === 'STUDENT'" @click="$router.push('/front/password')">修改密码</el-dropdown-item>
                <el-dropdown-item @click="logout">退出登录</el-dropdown-item>
              </el-dropdown-menu>
            </template>
          </el-dropdown>
        </div>
      </div>
    </div>
    <div class="main-body">
      <RouterView @updateUser="updateUser" />
    </div>
  </div>
</template>

<script setup>
  import router from "@/router/index.js";
  import { reactive } from "vue";
  import request from "@/utils/request.js";
  import {ElMessage} from "element-plus";

  const data = reactive({
    user: JSON.parse(localStorage.getItem('xm-user') || '{}'),
    top: '',
    noticeData: [],
    name: null,
  })

  const navTo = (url) => {
    if (!data.name) {
      ElMessage.warning('请输入搜索关键词')
      return
    }
    location.href = url
  }
  const logout = () => {
    localStorage.removeItem('xm-user')
    router.push('/login')
  }

  const updateUser = () => {
    data.user =  JSON.parse(localStorage.getItem('xm-user') || '{}')
  }

  const loadNotice = () => {
    request.get('/notice/selectAll').then(res => {
      data.noticeData = res.data
      let i = 0
      if (data.noticeData && data.noticeData.length) {
        data.top = data.noticeData[0].content
        setInterval(() => {
          data.top = data.noticeData[i].content
          i++
          if (i === data.noticeData.length) {
            i = 0
          }
        }, 2500)
      }
    })
  }
  loadNotice()
</script>

<style scoped>
@import "@/assets/css/front.css";
</style>