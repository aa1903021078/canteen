package com.example.service;

import cn.hutool.core.date.DateUtil;
import cn.hutool.http.HtmlUtil;
import com.example.entity.Account;
import com.example.entity.Admin;
import com.example.entity.Information;
import com.example.mapper.AdminMapper;
import com.example.mapper.InformationMapper;
import com.example.utils.TokenUtils;
import com.github.pagehelper.PageHelper;
import com.github.pagehelper.PageInfo;
import jakarta.annotation.Resource;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * 食堂资讯业务层方法
 */
@Service
public class InformationService {

    @Resource
    private InformationMapper informationMapper;
    @Resource
    private AdminMapper adminMapper;

    public void add(Information information) {
        Account currentUser = TokenUtils.getCurrentUser();
        information.setUsername(currentUser.getUsername());
        information.setTime(DateUtil.now());
        informationMapper.insert(information);
    }

    public void updateById(Information information) {
        informationMapper.updateById(information);
    }

    public void deleteById(Integer id) {
        informationMapper.deleteById(id);
    }

    public void deleteBatch(List<Integer> ids) {
        for (Integer id : ids) {
            informationMapper.deleteById(id);
        }
    }

    public Information selectById(Integer id) {
        return informationMapper.selectById(id);
    }

    public List<Information> selectAll(Information information) {
        return informationMapper.selectAll(information);
    }

    public PageInfo<Information> selectPage(Information information, Integer pageNum, Integer pageSize) {
        PageHelper.startPage(pageNum, pageSize);
        List<Information> list = informationMapper.selectAll(information);
        // 做一下处理
        for (Information dbInformation : list) {
            dbInformation.setContent(HtmlUtil.cleanHtmlTag(dbInformation.getContent()));
            Admin admin = adminMapper.selectByUsername(dbInformation.getUsername());
            dbInformation.setAvatar(admin.getAvatar());
        }
        return PageInfo.of(list);
    }

}
