package com.example.service;

import cn.hutool.core.collection.CollectionUtil;
import cn.hutool.core.date.DateUtil;
import com.example.common.enums.RoleEnum;
import com.example.entity.Account;
import com.example.entity.Dish;
import com.example.entity.History;
import com.example.mapper.DishMapper;
import com.example.mapper.HistoryMapper;
import com.example.utils.TokenUtils;
import com.github.pagehelper.PageHelper;
import com.github.pagehelper.PageInfo;
import jakarta.annotation.Resource;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * 浏览记录业务层方法
 */
@Service
public class HistoryService {

    @Resource
    private HistoryMapper historyMapper;
    @Resource
    private DishMapper dishMapper;

    public void add(History history) {
        Account currentUser = TokenUtils.getCurrentUser();
        history.setStudentId(currentUser.getId());
        // 先检查数据库里该学生有没有浏览过该菜品
        List<History> histories = historyMapper.selectAll(history);
        if (CollectionUtil.isNotEmpty(histories)) {
            // 如果浏览过，更新一下浏览记录里的最新时间
            History dbHistory = histories.get(0);
            dbHistory.setTime(DateUtil.now());
            historyMapper.updateById(dbHistory);
        } else {
            // 如果没有浏览过，向数据库里新增一条浏览记录
            history.setTime(DateUtil.now());
            historyMapper.insert(history);
        }
    }

    public void updateById(History history) {
        historyMapper.updateById(history);
    }

    public void deleteById(Integer id) {
        historyMapper.deleteById(id);
    }

    public void deleteBatch(List<Integer> ids) {
        for (Integer id : ids) {
            historyMapper.deleteById(id);
        }
    }

    public History selectById(Integer id) {
        return historyMapper.selectById(id);
    }

    public List<History> selectAll(History history) {
        return historyMapper.selectAll(history);
    }

    public PageInfo<History> selectPage(History history, Integer pageNum, Integer pageSize) {
        Account currentUser = TokenUtils.getCurrentUser();
        if (RoleEnum.STUDENT.name().equals(currentUser.getRole())) {
            history.setStudentId(currentUser.getId());
        }
        PageHelper.startPage(pageNum, pageSize);
        List<History> list = historyMapper.selectAll(history);
        for (History dbHistory : list) {
            Integer dishId = dbHistory.getDishId();
            Dish dish = dishMapper.selectById(dishId);
            dbHistory.setDish(dish);
        }
        return PageInfo.of(list);
    }

}
