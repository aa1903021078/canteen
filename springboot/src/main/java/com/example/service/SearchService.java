package com.example.service;

import cn.hutool.core.collection.CollectionUtil;
import cn.hutool.core.date.DateUtil;
import com.example.entity.Search;
import com.example.mapper.SearchMapper;
import com.github.pagehelper.PageHelper;
import com.github.pagehelper.PageInfo;
import jakarta.annotation.Resource;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * 搜索信息业务层方法
 */
@Service
public class SearchService {

    @Resource
    private SearchMapper searchMapper;

    public void add(Search search) {
        List<Search> searches = searchMapper.selectAll(search);
        if (CollectionUtil.isNotEmpty(searches)) {
            Search dbSearch = searches.get(0);
            deleteById(dbSearch.getId());
        }
        searchMapper.insert(search);
    }

    public void deleteById(Integer id) {
        searchMapper.deleteById(id);
    }

    public void deleteBatch(List<Integer> ids) {
        for (Integer id : ids) {
            searchMapper.deleteById(id);
        }
    }

    public Search selectById(Integer id) {
        return searchMapper.selectById(id);
    }

    public List<Search> selectAll(Search search) {
        return searchMapper.selectAll(search);
    }

    public PageInfo<Search> selectPage(Search search, Integer pageNum, Integer pageSize) {
        PageHelper.startPage(pageNum, pageSize);
        List<Search> list = searchMapper.selectAll(search);
        return PageInfo.of(list);
    }

}
