package com.example.service;

import cn.hutool.core.collection.CollectionUtil;
import cn.hutool.core.date.DateUtil;
import com.example.common.enums.RoleEnum;
import com.example.entity.Account;
import com.example.entity.Dish;
import com.example.entity.Praise;
import com.example.mapper.DishMapper;
import com.example.mapper.PraiseMapper;
import com.example.utils.TokenUtils;
import com.github.pagehelper.PageHelper;
import com.github.pagehelper.PageInfo;
import jakarta.annotation.Resource;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * 点赞信息业务层方法
 */
@Service
public class PraiseService {

    @Resource
    private PraiseMapper praiseMapper;
    @Resource
    private DishMapper dishMapper;

    public void add(Praise praise) {
        Account currentUser = TokenUtils.getCurrentUser();
        praise.setStudentId(currentUser.getId());
        // 先检查该学生是否给该菜品点过赞，如果有就删掉记录（取消点赞），如果没有就新增一条点赞记录
        List<Praise> praises = praiseMapper.selectAll(praise);
        if (CollectionUtil.isNotEmpty(praises)) {
            // 说明已点赞
            Praise dbPraise = praises.get(0);
            deleteById(dbPraise.getId());
        } else {
            praiseMapper.insert(praise);
        }
    }

    public void deleteById(Integer id) {
        praiseMapper.deleteById(id);
    }

    public void deleteBatch(List<Integer> ids) {
        for (Integer id : ids) {
            praiseMapper.deleteById(id);
        }
    }

    public Praise selectById(Integer id) {
        return praiseMapper.selectById(id);
    }

    public List<Praise> selectAll(Praise praise) {
        return praiseMapper.selectAll(praise);
    }

    public PageInfo<Praise> selectPage(Praise praise, Integer pageNum, Integer pageSize) {
        Account currentUser = TokenUtils.getCurrentUser();
        if (RoleEnum.STUDENT.name().equals(currentUser.getRole())) {
            praise.setStudentId(currentUser.getId());
        }
        PageHelper.startPage(pageNum, pageSize);
        List<Praise> list = praiseMapper.selectAll(praise);
        for (Praise dbPraise : list) {
            Integer dishId = dbPraise.getDishId();
            Dish dish = dishMapper.selectById(dishId);
            dbPraise.setDish(dish);
        }
        return PageInfo.of(list);
    }

}
