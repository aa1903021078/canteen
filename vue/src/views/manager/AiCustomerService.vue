<template>
  <div class="ai-service-container">
    <div class="chat-header">
      <div class="header-title">
        <el-icon><ChatDotRound /></el-icon>
        <span>AI智能客服</span>
      </div>
      <el-button type="danger" text @click="clearHistory">清空对话</el-button>
    </div>

    <div class="chat-messages" ref="messagesContainer">
      <div v-for="(msg, index) in messages" :key="index" :class="['message-item', msg.role]">
        <div class="message-avatar">
          <img v-if="msg.role === 'user'" :src="userAvatar" alt="用户">
          <img v-else src="@/assets/imgs/logo.png" alt="AI">
        </div>
        <div class="message-content">
          <div class="message-text">{{ msg.content }}</div>
          <div class="message-time">{{ msg.time }}</div>
        </div>
      </div>
      <div v-if="isLoading" class="message-item assistant">
        <div class="message-avatar">
          <img src="@/assets/imgs/logo.png" alt="AI">
        </div>
        <div class="message-content">
          <div class="message-text typing">
            <span></span><span></span><span></span>
          </div>
        </div>
      </div>
    </div>

    <div class="chat-input-area">
      <el-input
        v-model="inputMessage"
        type="textarea"
        :rows="3"
        placeholder="请输入您的问题..."
        @keydown.enter.prevent="handleEnter"
      />
      <el-button type="primary" @click="sendMessage" :disabled="!inputMessage.trim() || isLoading">
        <el-icon><Promotion /></el-icon>
        发送
      </el-button>
    </div>
  </div>
</template>

<script setup>
import { reactive, ref, nextTick, onMounted } from 'vue'
import { ElMessage } from 'element-plus'
import CryptoJS from 'crypto-js'

// 讯飞星火API配置
const APPID = '29b2d545'
const API_SECRET = 'MGM0ZThmYTZiNGY3YjlkZWQxZmFjNWJl'
const API_KEY = '1adc0cf4a649e80a618a61242093a1c3'
const WS_URL = 'wss://spark-api.xf-yun.com/v1.1/chat'
const DOMAIN = 'lite'

const messages = reactive([])
const inputMessage = ref('')
const isLoading = ref(false)
const messagesContainer = ref(null)
const userAvatar = ref('')

let websocket = null
let currentResponse = ''

onMounted(() => {
  // 获取当前用户头像
  const user = JSON.parse(localStorage.getItem('xm-user') || '{}')
  userAvatar.value = user.avatar || '@/assets/imgs/logo.png'
  
  // 添加欢迎消息
  messages.push({
    role: 'assistant',
    content: '您好！我是食堂AI客服，有什么可以帮助您的吗？',
    time: getCurrentTime()
  })
})

// 获取当前时间
const getCurrentTime = () => {
  const now = new Date()
  return `${now.getHours().toString().padStart(2, '0')}:${now.getMinutes().toString().padStart(2, '0')}`
}

// 生成鉴权URL
const getAuthUrl = () => {
  const url = new URL(WS_URL)
  const host = url.host
  const path = url.pathname
  const date = new Date().toUTCString()
  
  const signatureOrigin = `host: ${host}\ndate: ${date}\nGET ${path} HTTP/1.1`
  const signatureSha = CryptoJS.HmacSHA256(signatureOrigin, API_SECRET)
  const signature = CryptoJS.enc.Base64.stringify(signatureSha)
  
  const authorizationOrigin = `api_key="${API_KEY}", algorithm="hmac-sha256", headers="host date request-line", signature="${signature}"`
  const authorization = btoa(authorizationOrigin)
  
  return `${WS_URL}?authorization=${authorization}&date=${encodeURIComponent(date)}&host=${host}`
}

// 发送消息
const sendMessage = () => {
  if (!inputMessage.value.trim()) {
    return
  }

  const userMessage = {
    role: 'user',
    content: inputMessage.value.trim(),
    time: getCurrentTime()
  }
  
  messages.push(userMessage)
  const question = inputMessage.value.trim()
  inputMessage.value = ''
  
  scrollToBottom()
  
  // 连接WebSocket并发送消息
  connectWebSocket(question)
}

// 连接WebSocket
const connectWebSocket = (question) => {
  isLoading.value = true
  currentResponse = ''
  
  const authUrl = getAuthUrl()
  websocket = new WebSocket(authUrl)
  
  websocket.onopen = () => {
    const params = {
      header: {
        app_id: APPID,
        uid: 'user_' + Date.now()
      },
      parameter: {
        chat: {
          domain: DOMAIN,
          temperature: 0.5,
          max_tokens: 2048
        }
      },
      payload: {
        message: {
          text: [
            {
              role: 'user',
              content: question
            }
          ]
        }
      }
    }
    
    websocket.send(JSON.stringify(params))
  }
  
  websocket.onmessage = (event) => {
    const data = JSON.parse(event.data)
    
    if (data.header.code !== 0) {
      ElMessage.error('AI服务异常: ' + data.header.message)
      isLoading.value = false
      websocket.close()
      return
    }
    
    const text = data.payload.choices.text
    text.forEach(item => {
      currentResponse += item.content
    })
    
    // 如果是最后一条消息
    if (data.header.status === 2) {
      messages.push({
        role: 'assistant',
        content: currentResponse,
        time: getCurrentTime()
      })
      isLoading.value = false
      websocket.close()
      scrollToBottom()
    }
  }
  
  websocket.onerror = (error) => {
    console.error('WebSocket错误:', error)
    ElMessage.error('连接AI服务失败，请稍后重试')
    isLoading.value = false
  }
  
  websocket.onclose = () => {
    isLoading.value = false
  }
}

// 处理回车键
const handleEnter = (e) => {
  if (e.ctrlKey || e.metaKey) {
    inputMessage.value += '\n'
  } else {
    sendMessage()
  }
}

// 清空对话历史
const clearHistory = () => {
  messages.length = 0
  messages.push({
    role: 'assistant',
    content: '对话已清空，有什么可以帮助您的吗？',
    time: getCurrentTime()
  })
}

// 滚动到底部
const scrollToBottom = () => {
  nextTick(() => {
    if (messagesContainer.value) {
      messagesContainer.value.scrollTop = messagesContainer.value.scrollHeight
    }
  })
}
</script>

<style scoped>
.ai-service-container {
  display: flex;
  flex-direction: column;
  height: calc(100vh - 120px);
  background: #f5f7fa;
  border-radius: 8px;
  overflow: hidden;
}

.chat-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 20px;
  background: white;
  color: #333;
  border-bottom: 1px solid #e0e0e0;
}

.header-title {
  display: flex;
  align-items: center;
  font-size: 20px;
  font-weight: bold;
}

.header-title .el-icon {
  font-size: 24px;
  margin-right: 10px;
}

.chat-messages {
  flex: 1;
  padding: 20px;
  overflow-y: auto;
  background: white;
}

.message-item {
  display: flex;
  margin-bottom: 20px;
  animation: fadeIn 0.3s ease-in;
}

.message-item.user {
  flex-direction: row-reverse;
}

.message-avatar {
  width: 40px;
  height: 40px;
  border-radius: 50%;
  overflow: hidden;
  flex-shrink: 0;
}

.message-avatar img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.message-item.user .message-avatar {
  margin-left: 10px;
}

.message-item.assistant .message-avatar {
  margin-right: 10px;
}

.message-content {
  max-width: 70%;
}

.message-item.user .message-content {
  display: flex;
  flex-direction: column;
  align-items: flex-end;
}

.message-text {
  padding: 12px 16px;
  border-radius: 12px;
  word-wrap: break-word;
  white-space: pre-wrap;
  line-height: 1.6;
}

.message-item.user .message-text {
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
  border-bottom-right-radius: 4px;
}

.message-item.assistant .message-text {
  background: #f0f0f0;
  color: #333;
  border-bottom-left-radius: 4px;
}

.message-time {
  font-size: 12px;
  color: #999;
  margin-top: 5px;
}

.message-item.user .message-time {
  text-align: right;
}

.typing {
  display: flex;
  align-items: center;
  gap: 4px;
  padding: 16px !important;
}

.typing span {
  width: 8px;
  height: 8px;
  border-radius: 50%;
  background: #999;
  animation: typing 1.4s infinite;
}

.typing span:nth-child(2) {
  animation-delay: 0.2s;
}

.typing span:nth-child(3) {
  animation-delay: 0.4s;
}

@keyframes typing {
  0%, 60%, 100% {
    transform: translateY(0);
  }
  30% {
    transform: translateY(-10px);
  }
}

@keyframes fadeIn {
  from {
    opacity: 0;
    transform: translateY(10px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

.chat-input-area {
  padding: 20px;
  background: white;
  border-top: 1px solid #e0e0e0;
  display: flex;
  gap: 10px;
}

.chat-input-area .el-textarea {
  flex: 1;
}

.chat-input-area .el-button {
  height: 80px;
}

:deep(.el-textarea__inner) {
  resize: none;
  border-radius: 8px;
}

/* 滚动条样式 */
.chat-messages::-webkit-scrollbar {
  width: 6px;
}

.chat-messages::-webkit-scrollbar-thumb {
  background: #ddd;
  border-radius: 3px;
}

.chat-messages::-webkit-scrollbar-thumb:hover {
  background: #ccc;
}
</style>
