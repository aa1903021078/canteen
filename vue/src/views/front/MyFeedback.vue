<template>
  <div style="width: 70%; margin: 20px auto">
    <div style="font-size: 20px; margin-bottom: 20px">我的历史反馈（{{ data.total }}）</div>
    <div class="card">
      <el-input v-model="data.title" prefix-icon="Search" style="width: 240px; margin-right: 10px" placeholder="请输入反馈标题查询"></el-input>
      <el-button type="info" plain @click="loadFeedback">查询</el-button>
      <el-button type="warning" plain style="margin: 0 10px" @click="reset">重置</el-button>
    </div>
    <div class="card" style="margin-top: 10px">
      <el-table stripe :data="data.feedbackData">
        <el-table-column prop="title" label="反馈标题" show-overflow-tooltip />
        <el-table-column prop="question" label="反馈问题" show-overflow-tooltip />
        <el-table-column prop="idea" label="想法" show-overflow-tooltip />
        <el-table-column prop="createTime" label="反馈时间" width="180" />
        <el-table-column prop="content" label="回复内容" show-overflow-tooltip />
        <el-table-column prop="replyTime" label="回复时间" width="180" />
        <el-table-column label="操作" width="100" fixed="right">
          <template v-slot="scope">
            <el-button type="danger" circle :icon="Delete" @click="del(scope.row.id)"></el-button>
          </template>
        </el-table-column>
      </el-table>
    </div>
    <div style="margin-top: 20px" v-if="data.total">
      <el-pagination @current-change="loadFeedback" background layout="total, prev, pager, next" :page-size="data.pageSize" v-model:current-page="data.pageNum" :total="data.total" />
    </div>
  </div>
</template>
<script setup>
import {reactive} from "vue";
import {ElMessage, ElMessageBox} from "element-plus";
import request from "@/utils/request.js";
import {Delete, Edit} from "@element-plus/icons-vue";

const data = reactive({
  feedbackData: [],
  title: null,
  pageNum: 1,
  pageSize: 5,
  total: 0
})

const loadFeedback = () => {
  request.get('/feedback/selectPage', {
    params: {
      pageNum: data.pageNum,
      pageSize: data.pageSize,
      title: data.title,
    }
  }).then(res => {
    if (res.code === '200') {
      data.feedbackData = res.data.list
      data.total = res.data.total
    } else {
      ElMessage.error(res.msg)
    }
  })
}
loadFeedback()
const reset = () => {
  data.title = null
  loadFeedback()
}

const del = (id) => {
  ElMessageBox.confirm('删除后数据无法恢复，您确定删除吗？', '删除确认', { type: 'warning' }).then(res => {
    request.delete('/feedback/delete/' + id).then(res => {
      if (res.code === '200') {
        ElMessage.success("删除成功")
        loadFeedback()
      } else {
        ElMessage.error(res.msg)
      }
    })
  }).catch(err => {
    console.error(err)
  })
}
</script>