<template>
  <div style="width: 50%; margin: 20px auto; padding: 20px" class="card">
    <div style="font-size: 22px; text-align: center">提交您的反馈信息</div>
    <div style="margin-top: 10px">
      <el-form ref="formRef" :rules="data.rules" :model="data.form" label-width="80px" style="padding: 20px">
        <el-form-item prop="title" label="反馈标题">
          <el-input v-model="data.form.title" placeholder="请输入反馈标题"></el-input>
        </el-form-item>
        <el-form-item prop="question" label="反馈问题">
          <el-input type="textarea" :rows="4" v-model="data.form.question" placeholder="请输入反馈问题"></el-input>
        </el-form-item>
        <el-form-item prop="idea" label="您的想法">
          <el-input type="textarea" :rows="4" v-model="data.form.idea" placeholder="请输入您的想法"></el-input>
        </el-form-item>
      </el-form>
    </div>
    <div style="text-align: center">
      <el-button type="primary" style="padding: 20px 50px" @click="submit">提 交</el-button>
    </div>
  </div>
</template>
<script setup>
import {reactive, ref} from "vue";
import {ElMessage} from "element-plus";
import request from "@/utils/request.js";

const formRef = ref()
const data = reactive({
  form: {},
  rules: {
    title: [
      { required: true, message: '请输入标题', trigger: 'blur' }
    ],
    question: [
      { required: true, message: '请输入您的问题', trigger: 'blur' }
    ],
    idea: [
      { required: true, message: '请输入您的想法', trigger: 'blur' }
    ],
  }
})
const submit = () => {
  formRef.value.validate(valid => {
    if (valid) {
      request.post('/feedback/add', data.form).then(res => {
        if (res.code === '200') {
          ElMessage.success('反馈成功，等待管理员回复，您可以在我的反馈中查看回复信息')
          data.form = {}
        } else {
          ElMessage.error(res.msg)
        }
      })
    }
  })
}

</script>