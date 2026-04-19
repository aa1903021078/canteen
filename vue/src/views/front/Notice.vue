<template>
  <div style="width: 50%; margin: 20px auto" class="card">
    <div style="padding: 20px 30px; font-size: 18px; font-weight: bold">系统公告</div>
    <el-timeline style="max-width: 800px">
      <el-timeline-item
          v-for="(item) in data.noticeData"
          :key="item.id"
          color="lightgreen"
          :timestamp="item.time"
          placement="top"
      >
        <h4>{{ item.title }}</h4>
        <p>{{ item.content }}</p>
      </el-timeline-item>
    </el-timeline>
  </div>
</template>
<script setup>
import {reactive} from "vue";
import {ElMessage} from "element-plus";
import request from "@/utils/request.js";

const data = reactive({
  noticeData: []
})

const loadNotice = () => {
  request.get('/notice/selectAll').then(res => {
    if (res.code === '200') {
      data.noticeData = res.data
    } else {
      ElMessage.error(res.msg)
    }
  })
}
loadNotice()
</script>