package com.example.common.config;

import jakarta.annotation.Resource;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.config.annotation.InterceptorRegistry;
import org.springframework.web.servlet.config.annotation.ResourceHandlerRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;

@Configuration
public class WebConfig implements WebMvcConfigurer {

    @Resource
    private JWTInterceptor jwtInterceptor;

    /**
     * 配置静态资源映射
     */
    @Override
    public void addResourceHandlers(ResourceHandlerRegistry registry) {
        // 映射文件访问路径到实际文件存储路径
        String dir = System.getProperty("user.dir");
        java.io.File f = new java.io.File(dir + "/springboot/files/");
        String filePath = (f.exists() || !new java.io.File(dir + "/files/").exists())
                ? dir + "/springboot/files/" : dir + "/files/";
        registry.addResourceHandler("/files/**")
                .addResourceLocations("file:" + filePath);
    }

    @Override
    public void addInterceptors(InterceptorRegistry registry) {
        registry.addInterceptor(jwtInterceptor).addPathPatterns("/**")
                .excludePathPatterns("/")
                .excludePathPatterns(
                        "/login",
                        "/register",
                        "/files/**",
                        "/notice/selectAll",
                        "/sideshow/selectAll",
                        "/category/selectAll",
                        "/dish/selectPage",
                        "/dish/selectBySalesTop8",
                        "/search/selectAll",
                        "/ordersItem/selectAll",
                        "/praise/selectAll",
                        "/collect/selectAll",
                        "/dish/selectById/**",
                        "/information/selectPage",
                        "/information/selectById/**",
                        "/information/update",
                        "/search/add"
                );
    }

}
