#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
飞书话题团队模式 - 技术流程演示
Feishu Topic Team - Technical Demo

展示形式四（话题模式）的技术实现原理：
1. 单群组 + 多话题隔离机制
2. 消息路由与话题上下文管理
3. 跨话题状态同步
4. 汇总智能体的意见整合

Usage: python3 tech_demo.py
"""

import json
import time
from datetime import datetime
from typing import Dict, List, Optional
from dataclasses import dataclass, asdict
from enum import Enum

class TopicStatus(Enum):
    """话题状态"""
    IDLE = "空闲"
    DISCUSSING = "讨论中"
    COMPLETED = "已完成"
    SUMMARIZED = "已汇总"

@dataclass
class Topic:
    """话题定义"""
    id: str
    name: str
    role: str
    responsibilities: List[str]
    status: TopicStatus = TopicStatus.IDLE
    messages: List[Dict] = None
    
    def __post_init__(self):
        if self.messages is None:
            self.messages = []
    
    def add_message(self, sender: str, content: str):
        """添加消息到话题"""
        self.messages.append({
            "timestamp": datetime.now().isoformat(),
            "sender": sender,
            "content": content
        })
        self.status = TopicStatus.DISCUSSING
    
    def complete(self):
        """标记话题完成"""
        self.status = TopicStatus.COMPLETED

@dataclass
class SummaryAgent:
    """汇总智能体"""
    name: str = "汇总智能体"
    collected_opinions: Dict[str, List[str]] = None
    
    def __post_init__(self):
        if self.collected_opinions is None:
            self.collected_opinions = {}
    
    def collect_from_topic(self, topic: Topic):
        """从话题收集意见"""
        opinions = []
        for msg in topic.messages:
            if msg["sender"] == topic.role:
                opinions.append(msg["content"])
        self.collected_opinions[topic.name] = opinions
        topic.status = TopicStatus.SUMMARIZED
        return f"✅ 已收集 {topic.name} 的 {len(opinions)} 条意见"
    
    def generate_summary(self) -> str:
        """生成汇总报告"""
        report_lines = ["📊 多方意见汇总报告", "=" * 40]
        
        for topic_name, opinions in self.collected_opinions.items():
            report_lines.append(f"\n【{topic_name}】")
            for i, opinion in enumerate(opinions[:3], 1):  # 取前3条
                report_lines.append(f"  {i}. {opinion[:50]}...")
        
        report_lines.append("\n" + "=" * 40)
        report_lines.append("📝 综合建议：")
        report_lines.append("基于以上各方意见，建议...")
        
        return "\n".join(report_lines)

class FeishuTopicTeam:
    """飞书话题团队模式核心实现"""
    
    def __init__(self, group_name: str = "话题协作群"):
        self.group_name = group_name
        self.topics: Dict[str, Topic] = {}
        self.summary_agent = SummaryAgent()
        self.shared_state: Dict = {}
        
    def add_topic(self, topic_id: str, name: str, role: str, responsibilities: List[str]):
        """添加话题"""
        self.topics[topic_id] = Topic(
            id=topic_id,
            name=name,
            role=role,
            responsibilities=responsibilities
        )
        print(f"✅ 创建话题: {name} (角色: {role})")
    
    def route_message(self, topic_id: str, sender: str, content: str) -> str:
        """消息路由到指定话题"""
        if topic_id not in self.topics:
            return f"❌ 话题 {topic_id} 不存在"
        
        topic = self.topics[topic_id]
        topic.add_message(sender, content)
        
        # 模拟AI回复
        ai_response = self._simulate_ai_response(topic, content)
        topic.add_message(topic.role, ai_response)
        
        return f"[{topic.name}] {topic.role}: {ai_response[:80]}..."
    
    def _simulate_ai_response(self, topic: Topic, user_input: str) -> str:
        """模拟AI回复"""
        responses = {
            "企业视角": f"从企业角度分析：{user_input} 建议增加实践环节，强化岗位技能训练...",
            "教师视角": f"从教学角度分析：{user_input} 建议在第二学期开设，学生已有基础...",
            "学生视角": f"从学生角度反馈：{user_input} 希望增加更多实操机会，理论内容可以精简...",
            "方案汇总": f"综合各方意见：{user_input} 正在整合各话题意见，生成最终方案..."
        }
        return responses.get(topic.role, f"{topic.role}分析中...")
    
    def summarize_all_topics(self) -> str:
        """汇总所有话题"""
        print("\n🔄 开始汇总各话题意见...")
        
        for topic_id, topic in self.topics.items():
            if topic.status == TopicStatus.COMPLETED or topic.messages:
                result = self.summary_agent.collect_from_topic(topic)
                print(f"  {result}")
        
        summary = self.summary_agent.generate_summary()
        return summary
    
    def get_status(self) -> Dict:
        """获取整体状态"""
        return {
            "group": self.group_name,
            "topics_count": len(self.topics),
            "topics": {
                tid: {
                    "name": t.name,
                    "status": t.status.value,
                    "messages_count": len(t.messages)
                }
                for tid, t in self.topics.items()
            }
        }
    
    def print_architecture(self):
        """打印架构图"""
        print("""
╔════════════════════════════════════════════════════════════════╗
║           飞书话题团队模式（形式四）架构                        ║
╚════════════════════════════════════════════════════════════════╝

📱 单一飞书群组（开启话题模式）
┌─────────────────────────────────────────────────────────────┐
│                                                             │
│  ┌─────────────────────────────────────────────────────┐   │
│  │ 话题1: 企业视角                    [状态: {s1}]     │   │
│  │ ├─ 角色: 行业企业专家                                │   │
│  │ ├─ 职责: 分析岗位需求、技能要求                      │   │
│  │ └─ 上下文: 独立隔离                                  │   │
│  ├─────────────────────────────────────────────────────┤   │
│  │ 话题2: 教师视角                    [状态: {s2}]     │   │
│  │ ├─ 角色: 一线教师                                    │   │
│  │ ├─ 职责: 评估教学可行性、优化课程                    │   │
│  │ └─ 上下文: 独立隔离                                  │   │
│  ├─────────────────────────────────────────────────────┤   │
│  │ 话题3: 学生视角                    [状态: {s3}]     │   │
│  │ ├─ 角色: 学生代表                                    │   │
│  │ ├─ 职责: 反馈学习体验、提出改进                      │   │
│  │ └─ 上下文: 独立隔离                                  │   │
│  ├─────────────────────────────────────────────────────┤   │
│  │ 话题4: 方案汇总                    [状态: {s4}]     │   │
│  │ ├─ 角色: 汇总智能体                                  │   │
│  │ ├─ 职责: 收集意见、分类整理、输出方案                │   │
│  │ └─ 数据来源: 读取其他话题的讨论记录                  │   │
│  └─────────────────────────────────────────────────────┘   │
│                                                             │
│  💡 特点:                                                   │
│  • 所有话题在同一个群组，无需切换                           │
│  • 话题间上下文隔离，互不干扰                               │
│  • 汇总智能体可读取各话题记录                               │
│  • 历史记录统一，便于追溯                                   │
│                                                             │
└─────────────────────────────────────────────────────────────┘
        """.format(
            s1=self.topics.get("topic1", Topic("", "", "", [])).status.value if "topic1" in self.topics else "未启动",
            s2=self.topics.get("topic2", Topic("", "", "", [])).status.value if "topic2" in self.topics else "未启动",
            s3=self.topics.get("topic3", Topic("", "", "", [])).status.value if "topic3" in self.topics else "未启动",
            s4=self.topics.get("topic4", Topic("", "", "", [])).status.value if "topic4" in self.topics else "未启动"
        ))

def demo_scenario_1():
    """演示场景1：人才培养方案制定"""
    print("\n" + "="*60)
    print("演示场景：人才培养方案制定")
    print("="*60)
    
    # 初始化话题团队
    team = FeishuTopicTeam("数控专业人才培养方案讨论群")
    
    # 创建话题
    team.add_topic("topic1", "企业视角", "行业企业专家", 
                   ["分析岗位技能要求", "建议实践环节", "建议课程设置"])
    team.add_topic("topic2", "教师视角", "一线教师",
                   ["评估教学可行性", "优化课程体系", "改进教学方法"])
    team.add_topic("topic3", "学生视角", "学生代表",
                   ["反馈学习体验", "提出改进建议", "反馈学习痛点"])
    team.add_topic("topic4", "方案汇总", "方案汇总专家",
                   ["收集各话题意见", "分类整理", "输出人才培养方案"])
    
    # 打印架构
    team.print_architecture()
    
    # 模拟对话流程
    print("\n📝 模拟话题协作流程：")
    print("-" * 60)
    
    # 话题1讨论
    print("\n【话题1：企业视角】")
    print(team.route_message("topic1", "教师", "@企业视角 请分析数控专业岗位技能要求"))
    time.sleep(0.5)
    
    # 话题2讨论
    print("\n【话题2：教师视角】")
    print(team.route_message("topic2", "教师", "@教师视角 评估新增课程的教学可行性"))
    time.sleep(0.5)
    
    # 话题3讨论
    print("\n【话题3：学生视角】")
    print(team.route_message("topic3", "教师", "@学生视角 反馈当前课程的学习难度"))
    time.sleep(0.5)
    
    # 标记完成
    for tid in ["topic1", "topic2", "topic3"]:
        team.topics[tid].complete()
    
    # 汇总
    print("\n【话题4：方案汇总】")
    summary = team.summarize_all_topics()
    print(summary)
    
    # 打印状态
    print("\n📊 最终状态：")
    print(json.dumps(team.get_status(), indent=2, ensure_ascii=False))

def demo_message_routing():
    """演示消息路由机制"""
    print("\n" + "="*60)
    print("技术演示：消息路由与话题隔离")
    print("="*60)
    
    print("""
消息路由流程：

1. 用户发送消息：@企业视角 分析岗位需求
   
2. 系统解析@提及 → 确定目标话题：topic1（企业视角）
   
3. 消息路由：
   ┌─────────────────────────────────────┐
   │ 飞书群组                            │
   │   ↓                                 │
   │ OpenClaw Gateway                    │
   │   ↓                                 │
   │ 话题路由器                          │
   │   ├─ 提取@提及的目标角色            │
   │   ├─ 查询对应的话题ID               │
   │   └─ 路由到对应Agent                │
   │       ↓                             │
   │   Agent（企业视角AI）               │
   │   ├─ 加载话题上下文                 │
   │   ├─ 处理消息                       │
   │   └─ 生成回复                       │
   │       ↓                             │
   │   回复到话题1                       │
   └─────────────────────────────────────┘

4. 上下文隔离：
   • 话题1的上下文不会影响话题2
   • 每个话题有独立的对话历史
   • Agent只能看到当前话题的消息

5. 汇总机制：
   • 汇总Agent有权限读取所有话题
   • 收集各方意见后生成统一方案
    """)

def demo_comparison():
    """演示与其他模式的对比"""
    print("\n" + "="*60)
    print("四种模式对比")
    print("="*60)
    
    print("""
┌──────────┬─────────────────┬─────────────────┬─────────────────┬─────────────────┐
│   维度   │    形式一       │    形式二       │    形式三       │    形式四 ✅    │
│          │   Pipeline      │  File Blackboard│  Multi-Group    │   Topic Team    │
├──────────┼─────────────────┼─────────────────┼─────────────────┼─────────────────┤
│ 群组数   │ 1个             │ 无（文件）      │ 多个（4-7个）   │ 1个 ✅          │
│ 隔离方式 │ 顺序执行        │ 文件目录        │ 物理隔离        │ 话题隔离 ✅     │
│ 切换成本 │ 低              │ 中              │ 高              │ 最低 ✅         │
│ 历史记录 │ 统一            │ 文件即记录      │ 分散在各群      │ 统一 ✅         │
│ 手机体验 │ 好              │ 一般            │ 差（多群切换）  │ 最好 ✅         │
│ 适用场景 │ 标准化流程      │ 复杂项目管理    │ 团队协作        │ 多角度汇总 ✅   │
└──────────┴─────────────────┴─────────────────┴─────────────────┴─────────────────┘

形式四（话题模式）的独特优势：
✅ 单群组操作，用户体验最佳
✅ 话题隔离，上下文清晰
✅ 历史统一，便于追溯
✅ 适合需要多角度输入并汇总的任务
    """)

def main():
    """主函数"""
    print("""
╔════════════════════════════════════════════════════════════════╗
║     飞书话题团队模式（形式四）- 技术流程演示                   ║
║     Feishu Topic Team - Technical Demo                         ║
╚════════════════════════════════════════════════════════════════╝
    """)
    
    # 演示场景
    demo_scenario_1()
    
    # 演示技术原理
    demo_message_routing()
    
    # 演示模式对比
    demo_comparison()
    
    print("\n" + "="*60)
    print("演示完成！")
    print("="*60)
    print("""
💡 关键结论：

1. 形式四（话题模式）的核心价值：
   • 单群组 + 多话题 + 多AI + 最终汇总
   • 用户体验最佳，无需切换群组
   • 适合需要多角度输入并统一成果的任务

2. 技术实现要点：
   • 消息路由：@提及决定消息进入哪个话题
   • 上下文隔离：每个话题独立维护对话历史
   • 跨话题读取：汇总Agent可读取所有话题

3. 适用场景：
   • 人才培养方案制定
   • 课程标准制定
   • 教学改革方案设计
   • 教材内容审核
   • 学生评语撰写
   • ...等需要多方协商并汇总的任务

🚀 开始使用：发送触发词 "话题团队" 启动配置向导
    """)

if __name__ == "__main__":
    main()
