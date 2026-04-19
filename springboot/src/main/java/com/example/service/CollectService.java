package com.example.service;

import cn.hutool.core.collection.CollectionUtil;
import com.example.common.enums.RoleEnum;
import com.example.entity.Account;
import com.example.entity.Dish;
import com.example.entity.Collect;
import com.example.mapper.DishMapper;
import com.example.mapper.CollectMapper;
import com.example.utils.TokenUtils;
import com.github.pagehelper.PageHelper;
import com.github.pagehelper.PageInfo;
import jakarta.annotation.Resource;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * 收藏信息业务层方法
 */
@Service
public class CollectService {

    @Resource
    private CollectMapper collectMapper;
    @Resource
    private DishMapper dishMapper;

    public void add(Collect collect) {
        Account currentUser = TokenUtils.getCurrentUser();
        collect.setStudentId(currentUser.getId());
        // 检查该学生有没有收藏该菜品，如果有就删掉记录（取消收藏），如果没有就新增一条收藏记录
        List<Collect> collects = collectMapper.selectAll(collect);
        if (CollectionUtil.isNotEmpty(collects)) {
            // 说明已收藏
            Collect dbCollect = collects.get(0);
            deleteById(dbCollect.getId());
        } else {
            collectMapper.insert(collect);
        }
    }

    public void deleteById(Integer id) {
        collectMapper.deleteById(id);
    }

    public void deleteBatch(List<Integer> ids) {
        for (Integer id : ids) {
            collectMapper.deleteById(id);
        }
    }

    public Collect selectById(Integer id) {
        return collectMapper.selectById(id);
    }

    public List<Collect> selectAll(Collect collect) {
        return collectMapper.selectAll(collect);
    }

    public PageInfo<Collect> selectPage(Collect collect, Integer pageNum, Integer pageSize) {
        Account currentUser = TokenUtils.getCurrentUser();
        if (RoleEnum.STUDENT.name().equals(currentUser.getRole())) {
            collect.setStudentId(currentUser.getId());
        }
        PageHelper.startPage(pageNum, pageSize);
        List<Collect> list = collectMapper.selectAll(collect);
        for (Collect dbCollect : list) {
            Integer dishId = dbCollect.getDishId();
            Dish dish = dishMapper.selectById(dishId);
            dbCollect.setDish(dish);
        }
        return PageInfo.of(list);
    }

}
