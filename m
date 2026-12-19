Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0071606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 19:12:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=wdojBLtf
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C9D6E40C6A;
	Sat, 19 Dec 2026 19:12:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ahd-AJvbmf3N; Sat, 19 Dec 2026 19:12:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D98A240D08
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797707574;
	b=Aq/o+1fpPCpvL14T/F2OgpvJVwkJlM6QmYQSO/hYa7/29td/MtsNvDAgt1Tliv0loGGw
	 g1af4hVEy0wt+N5YRyr/majc5MfKhqaf8xbAxjaT3YlyLzyu4Tz2qhVch0JX/LCPVl339
	 vhhHeGfdYeedMK/yYXLV6K+u2U0PchRU79e+IA1tSu6ZpPWf/KQgDem6/E8t4njilcRvf
	 YsLAP18VcmiJDrbr4JMfeqVATw+leIBLJcPw1g4nzLn+sBbRpZNW0k32HKaAb+Od6oVn0
	 stRM/tftsm6EakLQ2QAyGcO+RvKOYxyL32/wFcz1EjKDyvueS3E3GijCplCHS/kFCNw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797707574;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=oAut2SQ1svZQ327Rs7lLLzVu+HjJaqwEa3pJl4JQNC0=;
	b=ZmnMT5iuLfJEFYPc21PiYd4dhUrgKme+r5bmt3sSV5po58d/e3lNfVdax7t7Y00dNFPY
	 P+d/1bbPWk32OpxW9tJkAiDACDFVHS0T1yKHWIXenUTJ5BZH1KKAgV4ED5myxYC/hH4MI
	 V7tTevbhL6uLH4ZcjZNnqw0Oc9wb6Gzc76XuHdupWPN7+1IUzZX/EP0R9U0YloeAWc91N
	 stCGnjxJ0v60xpC0ElQLSpvOkFxeoJyXDFqE11femFJHW6wrPVpJOdSixySf+SDg0Nxai
	 yZlebZkTzylOcBvzcJUKDXPTofMZP9XZNiPDWl/vi/Dl+WMNZi8QnlxAL52lImv5MtA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797707574;
	bh=oAut2SQ1svZQ327Rs7lLLzVu+HjJaqwEa3pJl4JQNC0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=wdojBLtfTJA3hf8+FWQZ044yZ4ix/3Gdi+58YPR4eTtKUqJxsGtwwUIUVVxnT0AlZ
	 e5SLbWRU5OeWm5t+qS7jbiET9/sjfpM2HaV3KFEv7UnNcJ9hTvuujMFL6BHHYOS69d
	 6mPzispSKloKQ3Vr340T1ZFQB1K+35VcRusUJxqGsRDBd1VStkXIKON1MC4RQ6oCsA
	 B1LRcUvlgHiKwvNRxtnRe6H+k6g7RuQXmOcVcG9NnZ+8tOLrDD6MqiHFdHy+lJrIGS
	 +6JAutbfDnQeay8Mlj1iucS25L+wLwhD2nS38vK0e9atb5pPxLsijTMyQq/snlVTNo
	 W6ca8N0zOxaHw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D98A240D08;
	Sat, 19 Dec 2026 19:12:53 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3A19C1A6
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 19:12:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3774B81E60
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 19:12:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KoWDrNhsWlkI for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 19:12:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 65EA581E5E
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2406:e500:4440:2::722"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2406:e500:4440:2::722;
 helo=chn02-bjs-obe.outbound.protection.partner.outlook.cn;
 envelope-from=joshua.yeong@starfivetech.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=starfivetech.com
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn
 (mail-bjschn02on20722.outbound.protection.partner.outlook.cn
 [IPv6:2406:e500:4440:2::722])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 65EA581E5E
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 19:12:30 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0520.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Sat, 19 Dec
 2026 19:12:14 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%5])
 with mapi id 15.21.0688.018; Sat, 19 Dec 2026 19:12:14 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, leo.liang@sifive.com, tim609@andestech.com,
 me@ziyao.cc, Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 01/11] riscv: dts: Add the StarFive JHB100 SoC core
Date: Sun, 20 Dec 2026 03:11:48 +0800
Message-ID: <20261219191158.2358549-2-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219191158.2358549-1-joshua.yeong@starfivetech.com>
References: <20261219191158.2358549-1-joshua.yeong@starfivetech.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: NT0PR01CA0019.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c510:c::22) To BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJXPR01MB0535:EE_|BJXPR01MB0520:EE_
X-MS-Office365-Filtering-Correlation-Id: 63c7df8f-fc5e-4d25-acaf-08df5e03fdab
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|52116014|376014|1800799024|56012099006|6133799003|261009223027099003|3023799007|18002099003|22082099003|260925022911599003|260925021311599003|260925021911599003|261102123227099003|261102124527099003|261028144727099003|261026135527099003|261026140227099003|261026130827099003|261026121527099003|261022113327099003|261022105027099003|261021123027099003|261022115727099003|261022075727099003|261021135927099003|261021130227099003|261021133027099003|261021121427099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: rb9akNBJEPIrAVSoIJs/QmX+2zZqxNUmZpTHGQG5PjYic9WF/0f7RlJabak2PUf4JZhOOShq9C5DS0kjQ1gF8FaP2Zyxk1u1gUiWPIb85BVv5TH1YfjDYqET7c1TBn2Yyye8h8TRwls87exn42tIn5RMNruZfGLjq+GRO8Ey4eBuBNesRK2kkVA2cr3EEPV/UPfurnvMfGTdEf74hXbWfKHamFLWG/mCMK7eK8iXcoeiIWlTUkeEQpbysyP85454sGUNRSSDS535gjr6k37PZYpKO2DBPPea9W3LjXv9y6tZc0YKGyhO+GRokhYTWv20x/C7C1rSagW5wvC7z5Lf8IkE02Waf5CtgtUoKeuSTcncEFv9sfabWlqttqZrFcwQWEDg95Z0GiAfh7bMln4JUJm4E5CyVaxPum6EynWtzg2UwvC3gCk+PqwI3falA80xl8n/EGCmp1OdhVq60s2phYgAjmh0232iV0uPdVgsKqbiPNxJGVQdO9CDoxvV53d2hErhTIp4kEYyS4kM0FoSZkoO+Y9LIdluqL1I9T7hkMLO+KlaDn5a7II/xbFjSNCS
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(52116014)(376014)(1800799024)(56012099006)(6133799003)(261009223027099003)(3023799007)(18002099003)(22082099003)(260925022911599003)(260925021311599003)(260925021911599003)(261102123227099003)(261102124527099003)(261028144727099003)(261026135527099003)(261026140227099003)(261026130827099003)(261026121527099003)(261022113327099003)(261022105027099003)(261021123027099003)(261022115727099003)(261022075727099003)(261021135927099003)(261021130227099003)(261021133027099003)(261021121427099003)(38350700014)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?+ylKTz5HzXznCdS/sGEcrFDB7piGpX+cjyb/NiAXXC0DtVoIA44PzgURYGDF?=
 =?us-ascii?Q?aJGmpX/6nbgK8vdTre3lO50X1W25tqUQAMCi+BqTuyk/2bqknJ7E6P5r5kwM?=
 =?us-ascii?Q?+xs+DHIB9GNM3nCrEKtMQ+OHAI+N4Yu/8BSwrJvPDpJcYrmz9nlmn9Csv5zd?=
 =?us-ascii?Q?K1TBnG3n5NZHiew+WyWkYipotvJcvaqzTSA/QH/tMWohfIRAF4j9y6hafEgc?=
 =?us-ascii?Q?LvlMb93WNGL5mKqoX8NqcRjMQpeQ1OmS/brUFqO6gOttSiKbp8TV9g+qrXAP?=
 =?us-ascii?Q?zrpGwuqer5RCKKh4e2sXjm4xEBUA4y88kUP24lLV86YDLZYuK4niukj0gKkc?=
 =?us-ascii?Q?VAWlzJpxPxA4nIvM+MxK2vSyF3v3wH7scXce24cRY+XeoyiGBMYMuiplRbma?=
 =?us-ascii?Q?gensxg3KxdXpvOnmTr7oqRPkbAUQjjmhuKWp/aKk8Hug1FzyJTus3jEPfTDw?=
 =?us-ascii?Q?sEyOjTpbCgGFkDHF72rzGiNUX0LJlmMpbF8EVHJdmv9leS6TWv59CCrFZaBT?=
 =?us-ascii?Q?oJ6h5PtZEDq24m4/zpg6tvsod+tHlnjsJTspNTv3ERp5FR31DYGPlKdqbQlR?=
 =?us-ascii?Q?b6kPmJPvfg0WpRF8YRUAfU+Y3nNYaRh39yC5dqPjUDRibQfngZHG6TILT0Jj?=
 =?us-ascii?Q?c/O/mpchil55/E0hBNysooNR8ZuSK8HKaN7O3cxItXfO4OpVGHBQnCSs0npV?=
 =?us-ascii?Q?uZOsTMGfOCFakLm8dN03V9oFJnFoW7slIzzVXGOlaz55nGgsf8YUtJ0qk3Oq?=
 =?us-ascii?Q?p/hodihn5nnvTFbQPVYCQRmUnzdH6q8DXFAN2aPrFGR/gOsPOa01q5Lm4o35?=
 =?us-ascii?Q?HnLVBiHlNE6n6cN0Vq40QcNwllGgc7CzOkOA11UFRniw/AVA95w8F6RF6fEV?=
 =?us-ascii?Q?BdsJKc9bYgzRbdmjGY2eP3+8BvjxODXzE0VZ2hB6hdOABMFjwK4uG1CP7GkN?=
 =?us-ascii?Q?grJEsk07dn7CfIGFp8cudirbB928JvJjBB5zwnHK+Lw8I2YPP/Fz8COi4jQ0?=
 =?us-ascii?Q?i37pYVi8wfWFbw/O3iXcDjzlj7VTgKgZFEm/futJBNABfhm0QNOnkw2/QVEL?=
 =?us-ascii?Q?hSfrdcHURncc/pgxpCw55ZBOnEUEJ8CjhVYZManJolc8hLzq3onSjQ2elSvJ?=
 =?us-ascii?Q?tyf6mdKw2Hh05ReXc45u5b011NmX1Qx0PegJcaXZQzSuQkAnRQ1hyAGOol/U?=
 =?us-ascii?Q?Um8KoIWgraBBWQK6WLxJjRBN8NCsm7stidqEonMtbM+3QWyLeuIzln+uYSRM?=
 =?us-ascii?Q?vz6klMl1f0xUmNlEEen8+GADz4rBqQEowhSnHo26qDFgWPuxz2uqtOpjf59X?=
 =?us-ascii?Q?J3ATnjcXhPXvx9pEMTiNTQpUWuEAC1fOR9dCRtesLFc9sh7u3gkT3Bh0k8wI?=
 =?us-ascii?Q?NlYAczScBPAqInFXLC/0upKMw80qrVc79dkbWkgR5njAiY1z6DJXaaLTlKIu?=
 =?us-ascii?Q?yA+mcG2a+qOQUby9epVKaXo5u2dZPToxFXutopgw+lz5LI/bt6XPPN4gBWv9?=
 =?us-ascii?Q?YPmEM2SUxRF48Gdnr/XZXhbqQTUNZPgpC8KNwZJbSN0DNrDKi/45ot5eksyx?=
 =?us-ascii?Q?LbK5FxPZZVqb/N0jWDl0g6jeHwWDGskP3rnfPgxodJ7r6b3RYl27lndazIFD?=
 =?us-ascii?Q?f+7iXVtNGwyYYbwfvcypSJpt5sItXM+sSa9z3WyNczJj3YeMuntbybZm7kPk?=
 =?us-ascii?Q?DmtaJlyI9AEUEBL7MytzaybHPRmAgWkhr4jHAnsHjPFaICwweLyDXeewe2cB?=
 =?us-ascii?Q?MlbeumvDRwt5uZ2seVV1+V/SQlefqFY=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 63c7df8f-fc5e-4d25-acaf-08df5e03fdab
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 19 Dec 2026 19:12:14.7435 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Q8UpJY6xpd2lFDdmqCR8v+zhNZZbxkl3AJjirOQ1PwO3mxNNNG7IxBLbMq6jvVdOLINRMeshf8v4CxxevmCzN/TdwaeZcPWFm0ZmkbiurzM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJXPR01MB0520
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add jhb100.dtsi with what a UART boot needs: the CPUs, clocks,
interrupt controllers, CRG domains, pin controllers and UARTs, with
the pinmux header, the UART pin groups and the reserved memory map.

Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
 MAINTAINERS                             |   1 +
 arch/riscv/dts/jhb100-pinctrl.dtsi      | 137 ++++
 arch/riscv/dts/jhb100-pinfunc.h         | 757 +++++++++++++++++++++
 arch/riscv/dts/jhb100-reserved-mem.dtsi | 210 ++++++
 arch/riscv/dts/jhb100.dtsi              | 867 ++++++++++++++++++++++++
 5 files changed, 1972 insertions(+)
 create mode 100644 arch/riscv/dts/jhb100-pinctrl.dtsi
 create mode 100644 arch/riscv/dts/jhb100-pinfunc.h
 create mode 100644 arch/riscv/dts/jhb100-reserved-mem.dtsi
 create mode 100644 arch/riscv/dts/jhb100.dtsi

diff --git a/MAINTAINERS b/MAINTAINERS
index e8b71a1d4fa..e86de437de5 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1598,6 +1598,7 @@ RISC-V STARFIVE JHB100
 M:	Joshua Yeong <joshua.yeong@starfivetech.com>
 S:	Maintained
 F:	arch/riscv/cpu/jhb100/
+F:	arch/riscv/dts/jhb100*
 F:	arch/riscv/include/asm/arch-jhb100/
 F:	board/starfive/jhb100/
 F:	drivers/clk/starfive/clk-jhb100*
diff --git a/arch/riscv/dts/jhb100-pinctrl.dtsi b/arch/riscv/dts/jhb100-pinctrl.dtsi
new file mode 100644
index 00000000000..4af9f3507c0
--- /dev/null
+++ b/arch/riscv/dts/jhb100-pinctrl.dtsi
@@ -0,0 +1,137 @@
+// SPDX-License-Identifier: GPL-2.0 OR MIT
+/*
+ * Copyright (c) 2025 StarFive Technology Co., Ltd.
+ */
+
+/* UART port pinmux */
+&pinctrl_sys2 {
+	uart5_pins: uart5-grp {
+		uart5-tx-pins {
+			pinmux = <PINMUX(PADNUM_SYS2_GPIO_A36,
+					 FUNC_SYS2_UART5_TX)>;
+		};
+
+		uart5-rx-pins {
+			pinmux = <PINMUX(PADNUM_SYS2_GPIO_A37,
+					 FUNC_SYS2_UART5_RX)>;
+			input-enable;
+		};
+	};
+
+	uart6_pins: uart6-grp {
+		uart6-tx-pins {
+			pinmux = <PINMUX(PADNUM_SYS2_GPIO_A38,
+					 FUNC_SYS2_UART6_TX)>;
+		};
+
+		uart6-rx-pins {
+			pinmux = <PINMUX(PADNUM_SYS2_GPIO_A39,
+					 FUNC_SYS2_UART6_RX)>;
+			input-enable;
+		};
+	};
+
+	uart7_pins: uart7-grp {
+		uart7-tx-pins {
+			pinmux = <PINMUX(PADNUM_SYS2_GPIO_A40,
+					 FUNC_SYS2_UART7_TX)>;
+		};
+
+		uart7-rx-pins {
+			pinmux = <PINMUX(PADNUM_SYS2_GPIO_A41,
+					 FUNC_SYS2_UART7_RX)>;
+			input-enable;
+		};
+	};
+
+	uart8_pins: uart8-grp {
+		uart8-tx-pins {
+			pinmux = <PINMUX(PADNUM_SYS2_GPIO_A42,
+					 FUNC_SYS2_UART8_TX)>;
+		};
+
+		uart8-rx-pins {
+			pinmux = <PINMUX(PADNUM_SYS2_GPIO_A43,
+					 FUNC_SYS2_UART8_RX)>;
+			input-enable;
+		};
+	};
+
+	uart9_pins: uart9-grp {
+		uart9-tx-pins {
+			pinmux = <PINMUX(PADNUM_SYS2_GPIO_A44,
+					 FUNC_SYS2_UART9_TX)>;
+		};
+
+		uart9-rx-pins {
+			pinmux = <PINMUX(PADNUM_SYS2_GPIO_A45,
+					 FUNC_SYS2_UART9_RX)>;
+			input-enable;
+		};
+	};
+
+	uart10_pins: uart10-grp {
+		uart10-tx-pins {
+			pinmux = <PINMUX(PADNUM_SYS2_GPIO_A46,
+					 FUNC_SYS2_UART10_TX)>;
+		};
+
+		uart10-rx-pins {
+			pinmux = <PINMUX(PADNUM_SYS2_GPIO_A47,
+					 FUNC_SYS2_UART10_RX)>;
+			input-enable;
+		};
+	};
+
+	uart11_pins: uart11-grp {
+		uart11-tx-pins {
+			pinmux = <PINMUX(PADNUM_SYS2_GPIO_A48,
+					 FUNC_SYS2_UART11_TX)>;
+		};
+
+		uart11-rx-pins {
+			pinmux = <PINMUX(PADNUM_SYS2_GPIO_A49,
+					 FUNC_SYS2_UART11_RX)>;
+			input-enable;
+		};
+	};
+
+	uart12_pins: uart12-grp {
+		uart12-tx-pins {
+			pinmux = <PINMUX(PADNUM_SYS2_GPIO_A50,
+					 FUNC_SYS2_UART12_TX)>;
+		};
+
+		uart12-rx-pins {
+			pinmux = <PINMUX(PADNUM_SYS2_GPIO_A51,
+					 FUNC_SYS2_UART12_RX)>;
+			input-enable;
+		};
+	};
+
+	uart13_pins: uart13-grp {
+		uart13-tx-pins {
+			pinmux = <PINMUX(PADNUM_SYS2_GPIO_A52,
+					 FUNC_SYS2_UART13_TX)>;
+		};
+
+		uart13-rx-pins {
+			pinmux = <PINMUX(PADNUM_SYS2_GPIO_A53,
+					 FUNC_SYS2_UART13_RX)>;
+			input-enable;
+		};
+	};
+
+	uart14_pins: uart14-grp {
+		uart14-tx-pins {
+			pinmux = <PINMUX(PADNUM_SYS2_GPIO_A54,
+					 FUNC_SYS2_UART14_TX)>;
+		};
+
+		uart14-rx-pins {
+			pinmux = <PINMUX(PADNUM_SYS2_GPIO_A55,
+					 FUNC_SYS2_UART14_RX)>;
+			input-enable;
+		};
+	};
+};
diff --git a/arch/riscv/dts/jhb100-pinfunc.h b/arch/riscv/dts/jhb100-pinfunc.h
new file mode 100644
index 00000000000..b913ef097b9
--- /dev/null
+++ b/arch/riscv/dts/jhb100-pinfunc.h
@@ -0,0 +1,757 @@
+/* SPDX-License-Identifier: GPL-2.0 OR MIT */
+/*
+ * Copyright (C) 2024 StarFive Technology Co., Ltd.
+ *
+ */
+
+#ifndef __JHB100_PINFUNC_H__
+#define __JHB100_PINFUNC_H__
+
+/*
+ * pinmux bits:
+ *  | 31 - 10  |  9 - 8   |  7 - 0  |
+ *  | reserved | function | gpio nr |
+ *
+ * func:     function value: 0, 1, or 2
+ * gpio nr:  gpio pad number, 0 through ngpios - 1
+ */
+#define PINMUX(n, func) ((((func) & 0x3) << 8) | ((n) & 0xff))
+
+/* pinctrl_sys0 pad numbers */
+#define PADNUM_SYS0_GPIO_A0				0
+#define PADNUM_SYS0_GPIO_A1				1
+#define PADNUM_SYS0_GPIO_A2				2
+#define PADNUM_SYS0_GPIO_A3				3
+
+/* pinctrl_sys0h pad numbers */
+#define PADNUM_SYS0H_GPIO_A4				0
+#define PADNUM_SYS0H_GPIO_A5				1
+#define PADNUM_SYS0H_GPIO_A6				2
+#define PADNUM_SYS0H_GPIO_A7				3
+#define PADNUM_SYS0H_GPIO_A8				4
+#define PADNUM_SYS0H_GPIO_A9				5
+#define PADNUM_SYS0H_GPIO_A10				6
+#define PADNUM_SYS0H_GPIO_A11				7
+#define PADNUM_SYS0H_GPIO_A12				8
+#define PADNUM_SYS0H_GPIO_A13				9
+#define PADNUM_SYS0H_GPIO_A14				10
+#define PADNUM_SYS0H_GPIO_A15				11
+
+/* pinctrl_sys1 pad numbers */
+#define PADNUM_SYS1_GPIO_A16				0
+#define PADNUM_SYS1_GPIO_A17				1
+#define PADNUM_SYS1_GPIO_A18				2
+#define PADNUM_SYS1_GPIO_A19				3
+#define PADNUM_SYS1_GPIO_A20				4
+#define PADNUM_SYS1_GPIO_A21				5
+#define PADNUM_SYS1_GPIO_A22				6
+#define PADNUM_SYS1_GPIO_A23				7
+
+/* pinctrl_sys2 pad numbers */
+#define PADNUM_SYS2_GPIO_A24				0
+#define PADNUM_SYS2_GPIO_A25				1
+#define PADNUM_SYS2_GPIO_A26				2
+#define PADNUM_SYS2_GPIO_A27				3
+#define PADNUM_SYS2_GPIO_A28				4
+#define PADNUM_SYS2_GPIO_A29				5
+#define PADNUM_SYS2_GPIO_A30				6
+#define PADNUM_SYS2_GPIO_A31				7
+#define PADNUM_SYS2_GPIO_A32				8
+#define PADNUM_SYS2_GPIO_A33				9
+#define PADNUM_SYS2_GPIO_A34				10
+#define PADNUM_SYS2_GPIO_A35				11
+#define PADNUM_SYS2_GPIO_A36				12
+#define PADNUM_SYS2_GPIO_A37				13
+#define PADNUM_SYS2_GPIO_A38				14
+#define PADNUM_SYS2_GPIO_A39				15
+#define PADNUM_SYS2_GPIO_A40				16
+#define PADNUM_SYS2_GPIO_A41				17
+#define PADNUM_SYS2_GPIO_A42				18
+#define PADNUM_SYS2_GPIO_A43				19
+#define PADNUM_SYS2_GPIO_A44				20
+#define PADNUM_SYS2_GPIO_A45				21
+#define PADNUM_SYS2_GPIO_A46				22
+#define PADNUM_SYS2_GPIO_A47				23
+#define PADNUM_SYS2_GPIO_A48				24
+#define PADNUM_SYS2_GPIO_A49				25
+#define PADNUM_SYS2_GPIO_A50				26
+#define PADNUM_SYS2_GPIO_A51				27
+#define PADNUM_SYS2_GPIO_A52				28
+#define PADNUM_SYS2_GPIO_A53				29
+#define PADNUM_SYS2_GPIO_A54				30
+#define PADNUM_SYS2_GPIO_A55				31
+#define PADNUM_SYS2_GPIO_A56				32
+#define PADNUM_SYS2_GPIO_A57				33
+#define PADNUM_SYS2_GPIO_A58				34
+#define PADNUM_SYS2_GPIO_A59				35
+#define PADNUM_SYS2_GPIO_A60				36
+
+/* pinctrl_per0 pad numbers */
+#define PADNUM_PER0_GPIO_B0				0
+#define PADNUM_PER0_GPIO_B1				1
+#define PADNUM_PER0_GPIO_B2				2
+#define PADNUM_PER0_GPIO_B3				3
+#define PADNUM_PER0_GPIO_B4				4
+#define PADNUM_PER0_GPIO_B5				5
+#define PADNUM_PER0_GPIO_B6				6
+#define PADNUM_PER0_GPIO_B7				7
+#define PADNUM_PER0_GPIO_B8				8
+#define PADNUM_PER0_GPIO_B9				9
+#define PADNUM_PER0_GPIO_B10				10
+#define PADNUM_PER0_GPIO_B11				11
+#define PADNUM_PER0_GPIO_B12				12
+#define PADNUM_PER0_GPIO_B13				13
+#define PADNUM_PER0_GPIO_B14				14
+#define PADNUM_PER0_GPIO_B15				15
+#define PADNUM_PER0_GPIO_B16				16
+#define PADNUM_PER0_GPIO_B17				17
+#define PADNUM_PER0_GPIO_B18				18
+#define PADNUM_PER0_GPIO_B19				19
+#define PADNUM_PER0_GPIO_B20				20
+#define PADNUM_PER0_GPIO_B21				21
+#define PADNUM_PER0_GPIO_B22				22
+#define PADNUM_PER0_GPIO_B23				23
+#define PADNUM_PER0_GPIO_B24				24
+#define PADNUM_PER0_GPIO_B25				25
+#define PADNUM_PER0_GPIO_B26				26
+#define PADNUM_PER0_GPIO_B27				27
+#define PADNUM_PER0_GPIO_B28				28
+#define PADNUM_PER0_GPIO_B29				29
+#define PADNUM_PER0_GPIO_B30				30
+#define PADNUM_PER0_GPIO_B31				31
+#define PADNUM_PER0_GPIO_B32				32
+#define PADNUM_PER0_GPIO_B33				33
+#define PADNUM_PER0_GPIO_B34				34
+#define PADNUM_PER0_GPIO_B35				35
+#define PADNUM_PER0_GPIO_B36				36
+#define PADNUM_PER0_GPIO_B37				37
+#define PADNUM_PER0_GPIO_B38				38
+#define PADNUM_PER0_GPIO_B39				39
+#define PADNUM_PER0_GPIO_B40				40
+#define PADNUM_PER0_GPIO_B41				41
+#define PADNUM_PER0_GPIO_B42				42
+#define PADNUM_PER0_GPIO_B43				43
+#define PADNUM_PER0_GPIO_B44				44
+#define PADNUM_PER0_GPIO_B45				45
+#define PADNUM_PER0_GPIO_B46				46
+#define PADNUM_PER0_GPIO_B47				47
+#define PADNUM_PER0_GPIO_B48				48
+#define PADNUM_PER0_GPIO_B49				49
+#define PADNUM_PER0_GPIO_B50				50
+#define PADNUM_PER0_GPIO_B51				51
+#define PADNUM_PER0_GPIO_B52				52
+#define PADNUM_PER0_GPIO_B53				53
+#define PADNUM_PER0_GPIO_B54				54
+#define PADNUM_PER0_GPIO_B55				55
+#define PADNUM_PER0_GPIO_B56				56
+#define PADNUM_PER0_GPIO_B57				57
+#define PADNUM_PER0_GPIO_B58				58
+#define PADNUM_PER0_GPIO_B59				59
+
+/* pinctrl_per1 pad numbers */
+#define PADNUM_PER1_GPIO_C0				0
+#define PADNUM_PER1_GPIO_C1				1
+#define PADNUM_PER1_GPIO_C2				2
+#define PADNUM_PER1_GPIO_C3				3
+#define PADNUM_PER1_GPIO_C4				4
+#define PADNUM_PER1_GPIO_C5				5
+#define PADNUM_PER1_GPIO_C6				6
+#define PADNUM_PER1_GPIO_C7				7
+#define PADNUM_PER1_GPIO_C8				8
+#define PADNUM_PER1_GPIO_C9				9
+#define PADNUM_PER1_GPIO_C10				10
+#define PADNUM_PER1_GPIO_C11				11
+#define PADNUM_PER1_GPIO_C12				12
+#define PADNUM_PER1_GPIO_C13				13
+#define PADNUM_PER1_GPIO_C14				14
+#define PADNUM_PER1_GPIO_C15				15
+#define PADNUM_PER1_GPIO_C16				16
+#define PADNUM_PER1_GPIO_C17				17
+#define PADNUM_PER1_GPIO_C18				18
+#define PADNUM_PER1_GPIO_C19				19
+#define PADNUM_PER1_GPIO_C20				20
+#define PADNUM_PER1_GPIO_C21				21
+#define PADNUM_PER1_GPIO_C22				22
+#define PADNUM_PER1_GPIO_C23				23
+#define PADNUM_PER1_GPIO_C24				24
+#define PADNUM_PER1_GPIO_C25				25
+#define PADNUM_PER1_GPIO_C26				26
+#define PADNUM_PER1_GPIO_C27				27
+#define PADNUM_PER1_GPIO_C28				28
+#define PADNUM_PER1_GPIO_C29				29
+#define PADNUM_PER1_GPIO_C30				30
+#define PADNUM_PER1_GPIO_C31				31
+#define PADNUM_PER1_GPIO_C32				32
+#define PADNUM_PER1_GPIO_C33				33
+#define PADNUM_PER1_GPIO_C34				34
+#define PADNUM_PER1_GPIO_C35				35
+
+/* pinctrl_per0 pad numbers */
+#define PADNUM_PER2_GPIO_D0				0
+#define PADNUM_PER2_GPIO_D1				1
+#define PADNUM_PER2_GPIO_D2				2
+#define PADNUM_PER2_GPIO_D3				3
+#define PADNUM_PER2_GPIO_D4				4
+#define PADNUM_PER2_GPIO_D5				5
+#define PADNUM_PER2_GPIO_D6				6
+#define PADNUM_PER2_GPIO_D7				7
+#define PADNUM_PER2_GPIO_D8				8
+#define PADNUM_PER2_GPIO_D9				9
+#define PADNUM_PER2_GPIO_D10				10
+#define PADNUM_PER2_GPIO_D11				11
+#define PADNUM_PER2_GPIO_D12				12
+#define PADNUM_PER2_GPIO_D13				13
+#define PADNUM_PER2_GPIO_D14				14
+#define PADNUM_PER2_GPIO_D15				15
+#define PADNUM_PER2_GPIO_D16				16
+#define PADNUM_PER2_GPIO_D17				17
+#define PADNUM_PER2_GPIO_D18				18
+#define PADNUM_PER2_GPIO_D19				19
+#define PADNUM_PER2_GPIO_D20				20
+#define PADNUM_PER2_GPIO_D21				21
+#define PADNUM_PER2_GPIO_D22				22
+#define PADNUM_PER2_GPIO_D23				23
+#define PADNUM_PER2_GPIO_D24				24
+#define PADNUM_PER2_GPIO_D25				25
+#define PADNUM_PER2_GPIO_D26				26
+#define PADNUM_PER2_GPIO_D27				27
+#define PADNUM_PER2_GPIO_D28				28
+#define PADNUM_PER2_GPIO_D29				29
+#define PADNUM_PER2_GPIO_D30				30
+
+/* pinctrl_per2pok pad numbers */
+#define PADNUM_PER2POK_GPIO_D31				0
+#define PADNUM_PER2POK_GPIO_D32				1
+#define PADNUM_PER2POK_GPIO_D33				2
+#define PADNUM_PER2POK_GPIO_D34				3
+#define PADNUM_PER2POK_GPIO_D35				4
+#define PADNUM_PER2POK_GPIO_D36				5
+#define PADNUM_PER2POK_GPIO_D37				6
+#define PADNUM_PER2POK_GPIO_D38				7
+#define PADNUM_PER2POK_GPIO_D39				8
+#define PADNUM_PER2POK_GPIO_D40				9
+#define PADNUM_PER2POK_GPIO_D41				10
+#define PADNUM_PER2POK_GPIO_D42				11
+#define PADNUM_PER2POK_GPIO_D43				12
+#define PADNUM_PER2POK_GPIO_D44				13
+#define PADNUM_PER2POK_GPIO_D45				14
+#define PADNUM_PER2POK_GPIO_D46				15
+#define PADNUM_PER2POK_GPIO_D47				16
+#define PADNUM_PER2POK_GPIO_D48				17
+
+/* pinctrl_per3 pad numbers */
+#define PADNUM_PER3_GPIO_E0				0
+#define PADNUM_PER3_GPIO_E1				1
+#define PADNUM_PER3_GPIO_E2				2
+#define PADNUM_PER3_GPIO_E3				3
+#define PADNUM_PER3_GPIO_E4				4
+#define PADNUM_PER3_GPIO_E5				5
+#define PADNUM_PER3_GPIO_E6				6
+#define PADNUM_PER3_GPIO_E7				7
+#define PADNUM_PER3_GPIO_E8				8
+#define PADNUM_PER3_GPIO_E9				9
+#define PADNUM_PER3_GPIO_E10				10
+#define PADNUM_PER3_GPIO_E11				11
+
+/* pinctrl_adc0 pad numbers */
+#define PADNUM_ADC0_GPIO_G0				0
+#define PADNUM_ADC0_GPIO_G1				1
+#define PADNUM_ADC0_GPIO_G2				2
+#define PADNUM_ADC0_GPIO_G3				3
+#define PADNUM_ADC0_GPIO_G4				4
+#define PADNUM_ADC0_GPIO_G5				5
+#define PADNUM_ADC0_GPIO_G6				6
+#define PADNUM_ADC0_GPIO_G7				7
+
+/* pinctrl_adc1 pad numbers */
+#define PADNUM_ADC1_GPIO_H0				0
+#define PADNUM_ADC1_GPIO_H1				1
+#define PADNUM_ADC1_GPIO_H2				2
+#define PADNUM_ADC1_GPIO_H3				3
+#define PADNUM_ADC1_GPIO_H4				4
+#define PADNUM_ADC1_GPIO_H5				5
+#define PADNUM_ADC1_GPIO_H6				6
+#define PADNUM_ADC1_GPIO_H7				7
+
+/* pinctrl_emmc pad numbers */
+#define PADNUM_EMMC_GPIO_F0				0
+#define PADNUM_EMMC_GPIO_F1				1
+#define PADNUM_EMMC_GPIO_F2				2
+#define PADNUM_EMMC_GPIO_F3				3
+#define PADNUM_EMMC_GPIO_F4				4
+#define PADNUM_EMMC_GPIO_F5				5
+#define PADNUM_EMMC_GPIO_F6				6
+#define PADNUM_EMMC_GPIO_F7				7
+#define PADNUM_EMMC_GPIO_F8				8
+#define PADNUM_EMMC_GPIO_F9				9
+#define PADNUM_EMMC_GPIO_F10				10
+#define PADNUM_EMMC_GPIO_F11				11
+
+/* pinctrl_vga pad numbers */
+#define PADNUM_VGA_GPIO_I0				0
+#define PADNUM_VGA_GPIO_I1				1
+#define PADNUM_VGA_GPIO_I2				2
+#define PADNUM_VGA_GPIO_I3				3
+
+/* Function Selection */
+
+/* pinctrl_sys0 pad function selection */
+#define FUNC_SYS0_DOM_HOSTSS_AUXPWRGOOD0		1
+#define FUNC_SYS0_DOM_HOSTSS_AUXPWRGOOD1		1
+#define FUNC_SYS0_HBLED					1
+#define FUNC_SYS0_PE2RST_OUT				0
+#define FUNC_SYS0_GPIO3					1
+
+/* pinctrl_sys0h pad function selection */
+#define FUNC_SYS0H_ESPI0_DATA0				1
+#define FUNC_SYS0H_ESPI0_DATA1				1
+#define FUNC_SYS0H_ESPI0_DATA2				1
+#define FUNC_SYS0H_ESPI0_DATA3				1
+#define FUNC_SYS0H_ESPI0_CLK				1
+#define FUNC_SYS0H_ESPI0_CS				1
+#define FUNC_SYS0H_ESPI0_ALERT				1
+#define FUNC_SYS0H_ESPI0_RESET				0
+#define FUNC_SYS0H_GPIO7				1
+#define FUNC_SYS0H_ESPI0_VW0				1
+#define FUNC_SYS0H_ESPI0_VW1				1
+#define FUNC_SYS0H_ESPI0_VW2				1
+#define FUNC_SYS0H_ESPI0_VW3				1
+#define FUNC_SYS0H_ESPI1_VW0				2
+#define FUNC_SYS0H_ESPI1_VW1				2
+#define FUNC_SYS0H_ESPI1_VW2				2
+#define FUNC_SYS0H_ESPI1_VW3				2
+#define FUNC_SYS0H_SCAP_TRIG0_A				3
+#define FUNC_SYS0H_SCAP_TRIG1_A				3
+
+/* pinctrl_sys1 pad numbers */
+#define FUNC_SYS1_ESPI1_DATA0				1
+#define FUNC_SYS1_ESPI1_DATA1				1
+#define FUNC_SYS1_ESPI1_DATA2				1
+#define FUNC_SYS1_ESPI1_DATA3				1
+#define FUNC_SYS1_ESPI1_CLK				1
+#define FUNC_SYS1_ESPI1_CS				1
+#define FUNC_SYS1_ESPI1_ALERT				1
+#define FUNC_SYS1_ESPI1_RESET				0
+#define FUNC_SYS1_GPIO7					1
+
+#define FUNC_SYS1_HOST0_PORT80_DATA_OUT0		2
+#define FUNC_SYS1_HOST0_PORT80_DATA_OUT1		2
+#define FUNC_SYS1_HOST0_PORT80_DATA_OUT2		2
+#define FUNC_SYS1_HOST0_PORT80_DATA_OUT3		2
+#define FUNC_SYS1_HOST0_PORT80_DATA_OUT4		2
+#define FUNC_SYS1_HOST0_PORT80_DATA_OUT5		2
+#define FUNC_SYS1_HOST0_PORT80_DATA_OUT6		2
+#define FUNC_SYS1_HOST0_PORT80_DATA_OUT7		2
+
+#define FUNC_SYS1_HOST1_PORT80_DATA_OUT0		3
+#define FUNC_SYS1_HOST1_PORT80_DATA_OUT1		3
+#define FUNC_SYS1_HOST1_PORT80_DATA_OUT2		3
+#define FUNC_SYS1_HOST1_PORT80_DATA_OUT3		3
+#define FUNC_SYS1_HOST1_PORT80_DATA_OUT4		3
+#define FUNC_SYS1_HOST1_PORT80_DATA_OUT5		3
+#define FUNC_SYS1_HOST1_PORT80_DATA_OUT6		3
+#define FUNC_SYS1_HOST1_PORT80_DATA_OUT7		3
+
+/* pinctrl_sys2 pad function selection */
+#define FUNC_SYS2_UART_CTS				1
+#define FUNC_SYS2_UART_RTS				1
+#define FUNC_SYS2_UART_DCD				1
+#define FUNC_SYS2_UART_DSR				1
+#define FUNC_SYS2_UART_DTR				1
+#define FUNC_SYS2_UART_RI				1
+#define FUNC_SYS2_UART0_TX				1
+#define FUNC_SYS2_UART0_RX				1
+#define FUNC_SYS2_UART1_TX				1
+#define FUNC_SYS2_UART1_RX				1
+#define FUNC_SYS2_UART2_TX				1
+#define FUNC_SYS2_UART2_RX				1
+#define FUNC_SYS2_UART3_TX				1
+#define FUNC_SYS2_UART3_RX				1
+#define FUNC_SYS2_UART4_TX				1
+#define FUNC_SYS2_UART4_RX				1
+#define FUNC_SYS2_UART5_TX				1
+#define FUNC_SYS2_UART5_RX				1
+#define FUNC_SYS2_UART6_TX				1
+#define FUNC_SYS2_UART6_RX				1
+#define FUNC_SYS2_UART7_TX				1
+#define FUNC_SYS2_UART7_RX				1
+#define FUNC_SYS2_UART8_TX				1
+#define FUNC_SYS2_UART8_RX				1
+#define FUNC_SYS2_UART9_TX				1
+#define FUNC_SYS2_UART9_RX				1
+#define FUNC_SYS2_UART10_TX				1
+#define FUNC_SYS2_UART10_RX				1
+#define FUNC_SYS2_UART11_TX				1
+#define FUNC_SYS2_UART11_RX				1
+#define FUNC_SYS2_UART12_TX				1
+#define FUNC_SYS2_UART12_RX				1
+#define FUNC_SYS2_UART13_TX				1
+#define FUNC_SYS2_UART13_RX				1
+#define FUNC_SYS2_UART14_TX				1
+#define FUNC_SYS2_UART14_RX				1
+
+#define FUNC_SYS2_I2C8_SMBALERT				2
+#define FUNC_SYS2_I2C9_SMBALERT				2
+#define FUNC_SYS2_I2C10_SMBALERT			2
+#define FUNC_SYS2_I2C11_SMBALERT			2
+#define FUNC_SYS2_I2C12_SMBALERT			2
+#define FUNC_SYS2_I2C13_SMBALERT			2
+#define FUNC_SYS2_I2C14_SMBALERT			2
+#define FUNC_SYS2_I2C15_SMBALERT			2
+#define FUNC_SYS2_HOST0_PORT80_DATA_OUT0		2
+#define FUNC_SYS2_HOST0_PORT80_DATA_OUT1		2
+#define FUNC_SYS2_HOST0_PORT80_DATA_OUT2		2
+#define FUNC_SYS2_HOST0_PORT80_DATA_OUT3		2
+#define FUNC_SYS2_HOST0_PORT80_DATA_OUT4		2
+#define FUNC_SYS2_HOST0_PORT80_DATA_OUT5		2
+#define FUNC_SYS2_HOST0_PORT80_DATA_OUT6		2
+#define FUNC_SYS2_HOST0_PORT80_DATA_OUT7		2
+#define FUNC_SYS2_JTAG_MST_TDI				2
+#define FUNC_SYS2_JTAG_MST_TRST_N			2
+#define FUNC_SYS2_JTAG_MST_TMS				2
+#define FUNC_SYS2_JTAG_MST_TCK				2
+#define FUNC_SYS2_JTAG_MST_TDO				2
+
+#define FUNC_SYS2_HOST1_PORT80_DATA_OUT0		3
+#define FUNC_SYS2_HOST1_PORT80_DATA_OUT1		3
+#define FUNC_SYS2_HOST1_PORT80_DATA_OUT2		3
+#define FUNC_SYS2_HOST1_PORT80_DATA_OUT3		3
+#define FUNC_SYS2_HOST1_PORT80_DATA_OUT4		3
+#define FUNC_SYS2_HOST1_PORT80_DATA_OUT5		3
+#define FUNC_SYS2_HOST1_PORT80_DATA_OUT6		3
+#define FUNC_SYS2_HOST1_PORT80_DATA_OUT7		3
+
+/* pinctrl_per0 function numbers */
+#define FUNC_PER0_I2C0_CLK				1
+#define FUNC_PER0_I2C0_DATA				1
+#define FUNC_PER0_I2C1_CLK				1
+#define FUNC_PER0_I2C1_DATA				1
+#define FUNC_PER0_I2C2_CLK				1
+#define FUNC_PER0_I2C2_DATA				1
+#define FUNC_PER0_I2C3_CLK				1
+#define FUNC_PER0_I2C3_DATA				1
+#define FUNC_PER0_I2C4_CLK				1
+#define FUNC_PER0_I2C4_DATA				1
+#define FUNC_PER0_I2C5_CLK				1
+#define FUNC_PER0_I2C5_DATA				1
+#define FUNC_PER0_I2C6_CLK				1
+#define FUNC_PER0_I2C6_DATA				1
+#define FUNC_PER0_I2C7_CLK				1
+#define FUNC_PER0_I2C7_DATA				1
+#define FUNC_PER0_I2C8_CLK				1
+#define FUNC_PER0_I2C8_DATA				1
+#define FUNC_PER0_I2C9_CLK				1
+#define FUNC_PER0_I2C9_DATA				1
+#define FUNC_PER0_I2C10_CLK				1
+#define FUNC_PER0_I2C10_DATA				1
+#define FUNC_PER0_I2C11_CLK				1
+#define FUNC_PER0_I2C11_DATA				1
+#define FUNC_PER0_I2C12_CLK				1
+#define FUNC_PER0_I2C12_DATA				1
+#define FUNC_PER0_I2C13_CLK				1
+#define FUNC_PER0_I2C13_DATA				1
+#define FUNC_PER0_SMBUS0_SMBALERT			1
+#define FUNC_PER0_SMBUS1_SMBALERT			1
+#define FUNC_PER0_SMBUS2_SMBALERT			1
+#define FUNC_PER0_SMBUS3_SMBALERT			1
+#define FUNC_PER0_SMBUS4_SMBALERT			1
+#define FUNC_PER0_SMBUS5_SMBALERT			1
+#define FUNC_PER0_SMBUS6_SMBALERT			1
+#define FUNC_PER0_SMBUS7_SMBALERT			1
+#define FUNC_PER0_MIPI_I3C12_SCL0			1
+#define FUNC_PER0_MIPI_I3C12_SDA0			1
+#define FUNC_PER0_MIPI_I3C13_SCL0			1
+#define FUNC_PER0_MIPI_I3C13_SDA0			1
+#define FUNC_PER0_MIPI_I3C14_SCL0			1
+#define FUNC_PER0_MIPI_I3C14_SDA0			1
+#define FUNC_PER0_MIPI_I3C15_SCL0			1
+#define FUNC_PER0_MIPI_I3C15_SDA0			1
+#define FUNC_PER0_MIPI_I3C0_SCL0			1
+#define FUNC_PER0_MIPI_I3C0_SDA0			1
+#define FUNC_PER0_MIPI_I3C1_SCL0			1
+#define FUNC_PER0_MIPI_I3C1_SDA0			1
+#define FUNC_PER0_MIPI_I3C2_SCL0			1
+#define FUNC_PER0_MIPI_I3C2_SDA0			1
+#define FUNC_PER0_MIPI_I3C3_SCL0			1
+#define FUNC_PER0_MIPI_I3C3_SDA0			1
+#define FUNC_PER0_MIPI_I3C4_SCL1			1
+#define FUNC_PER0_MIPI_I3C4_SDA1			1
+#define FUNC_PER0_MIPI_I3C5_SCL1			1
+#define FUNC_PER0_MIPI_I3C5_SDA1			1
+#define FUNC_PER0_MIPI_I3C6_SCL1			1
+#define FUNC_PER0_MIPI_I3C6_SDA1			1
+#define FUNC_PER0_MIPI_I3C7_SCL1			1
+#define FUNC_PER0_MIPI_I3C7_SDA1			1
+
+#define FUNC_PER0_MIPI_I3C4_SCL0			2
+#define FUNC_PER0_MIPI_I3C4_SDA0			2
+#define FUNC_PER0_MIPI_I3C5_SCL0			2
+#define FUNC_PER0_MIPI_I3C5_SDA0			2
+#define FUNC_PER0_MIPI_I3C6_SCL0			2
+#define FUNC_PER0_MIPI_I3C6_SDA0			2
+#define FUNC_PER0_MIPI_I3C7_SCL0			2
+#define FUNC_PER0_MIPI_I3C7_SDA0			2
+#define FUNC_PER0_MIPI_I3C8_SCL0			2
+#define FUNC_PER0_MIPI_I3C8_SDA0			2
+#define FUNC_PER0_MIPI_I3C9_SCL0			2
+#define FUNC_PER0_MIPI_I3C9_SDA0			2
+#define FUNC_PER0_MIPI_I3C10_SCL0			2
+#define FUNC_PER0_MIPI_I3C10_SDA0			2
+#define FUNC_PER0_MIPI_I3C11_SCL0			2
+#define FUNC_PER0_MIPI_I3C11_SDA0			2
+#define FUNC_PER0_GMAC2_MDC				2
+#define FUNC_PER0_GMAC2_MDIO				2
+#define FUNC_PER0_GMAC3_MDC				2
+#define FUNC_PER0_GMAC3_MDIO				2
+#define FUNC_PER0_GMAC1_MDC				2
+#define FUNC_PER0_GMAC1_MDIO				2
+#define FUNC_PER0_WDT0_3_OR_RESET_OUTPUT		2
+#define FUNC_PER0_WDT_SECRP_RESET_OUTPUT		2
+#define FUNC_PER0_WDT4_RESET_OUTPUT			2
+#define FUNC_PER0_WDT4_RESTART_INPUT			2
+
+/* pinctrl_per1 pad function selection */
+#define FUNC_PER1_SPI0_N_SS_OUT_0			1
+#define FUNC_PER1_SPI0_N_SS_OUT_1			1
+#define FUNC_PER1_SPI0_SCLK_OUT				1
+#define FUNC_PER1_SPI0_TX				1
+#define FUNC_PER1_SPI0_RX				1
+#define FUNC_PER1_SFC0_N_SS_OUT_0			1
+#define FUNC_PER1_SFC0_N_SS_OUT_1			1
+#define FUNC_PER1_SFC0_SCLK_OUT				1
+#define FUNC_PER1_SFC0_IO0				1
+#define FUNC_PER1_SFC0_IO1				1
+#define FUNC_PER1_SFC0_IO2				1
+#define FUNC_PER1_SFC0_IO3				1
+#define FUNC_PER1_SFC1_N_SS_OUT_0			1
+#define FUNC_PER1_SFC1_N_SS_OUT_1			1
+#define FUNC_PER1_SFC1_N_SS_OUT_2			1
+#define FUNC_PER1_SFC1_SCLK_OUT				1
+#define FUNC_PER1_SFC1_IO0				1
+#define FUNC_PER1_SFC1_IO1				1
+#define FUNC_PER1_SFC1_IO2				1
+#define FUNC_PER1_SFC1_IO3				1
+#define FUNC_PER1_SFC2_N_SS_OUT_0			1
+#define FUNC_PER1_SFC2_N_SS_OUT_1			1
+#define FUNC_PER1_SFC2_N_SS_OUT_2			1
+#define FUNC_PER1_SFC2_SCLK_OUT				1
+#define FUNC_PER1_SFC2_IO0				1
+#define FUNC_PER1_SFC2_IO1				1
+#define FUNC_PER1_SFC2_IO2				1
+#define FUNC_PER1_SFC2_IO3				1
+#define FUNC_PER1_SGPIO0_M_CLK				1
+#define FUNC_PER1_SGPIO0_M_LOAD				1
+#define FUNC_PER1_SGPIO0_M_DATA_OUT			1
+#define FUNC_PER1_SGPIO0_M_DATA_IN			1
+#define FUNC_PER1_I2C14_CLK				1
+#define FUNC_PER1_I2C14_DATA				1
+#define FUNC_PER1_I2C15_CLK				1
+#define FUNC_PER1_I2C15_DATA				1
+
+#define FUNC_PER1_SGPIO1_M_CLK				2
+#define FUNC_PER1_SGPIO1_M_LOAD				2
+#define FUNC_PER1_SGPIO1_M_DATA_OUT			2
+#define FUNC_PER1_SGPIO1_M_DATA_IN			2
+
+/* pinctrl_per2 function selection */
+#define FUNC_PER2_FAN0_TACH_I_0				1
+#define FUNC_PER2_FAN0_TACH_I_1				1
+#define FUNC_PER2_FAN0_TACH_I_2				1
+#define FUNC_PER2_FAN0_TACH_I_3				1
+#define FUNC_PER2_FAN0_TACH_I_4				1
+#define FUNC_PER2_FAN0_TACH_I_5				1
+#define FUNC_PER2_FAN0_TACH_I_6				1
+#define FUNC_PER2_FAN0_TACH_I_7				1
+#define FUNC_PER2_FAN0_TACH_I_8				1
+#define FUNC_PER2_FAN0_TACH_I_9				1
+#define FUNC_PER2_FAN0_TACH_I_10			1
+#define FUNC_PER2_FAN0_TACH_I_11			1
+#define FUNC_PER2_FAN0_TACH_I_12			1
+#define FUNC_PER2_FAN0_TACH_I_13			1
+#define FUNC_PER2_FAN0_TACH_I_14			1
+#define FUNC_PER2_FAN0_TACH_I_15			1
+#define FUNC_PER2_GMAC2_RGMII_RX_CLK			1
+#define FUNC_PER2_GMAC2_RGMII_RXCTL			1
+#define FUNC_PER2_GMAC2_RGMII_PHY_RXD0			1
+#define FUNC_PER2_GMAC2_RGMII_PHY_RXD1			1
+#define FUNC_PER2_GMAC2_RGMII_PHY_RXD2			1
+#define FUNC_PER2_GMAC2_RGMII_PHY_RXD3			1
+#define FUNC_PER2_GMAC2_RGMII_TX_CLK			1
+#define FUNC_PER2_GMAC2_RGMII_TXCTL			1
+#define FUNC_PER2_GMAC2_RGMII_PHY_TX0			1
+#define FUNC_PER2_GMAC2_RGMII_PHY_TX1			1
+#define FUNC_PER2_GMAC2_RGMII_PHY_TX2			1
+#define FUNC_PER2_GMAC2_RGMII_PHY_TX3			1
+
+#define FUNC_PER2_GMAC2_RMII_RX_CLK			2
+#define FUNC_PER2_GMAC2_RMII_CRSDV			2
+#define FUNC_PER2_GMAC2_RMII_PHY_RXD0			2
+#define FUNC_PER2_GMAC2_RMII_PHY_RXD1			2
+#define FUNC_PER2_GMAC2_RMII_RX_CKO			2
+#define FUNC_PER2_GMAC2_RMII_TXEN			2
+#define FUNC_PER2_GMAC2_RMII_PHY_TXD0			2
+#define FUNC_PER2_GMAC2_RMII_PHY_TXD1			2
+
+#define FUNC_PER2_HOSTSS0_PORT80_DATA_OUT0		2
+#define FUNC_PER2_HOSTSS0_PORT80_DATA_OUT1		2
+#define FUNC_PER2_HOSTSS0_PORT80_DATA_OUT2		2
+#define FUNC_PER2_HOSTSS0_PORT80_DATA_OUT3		2
+#define FUNC_PER2_HOSTSS0_PORT80_DATA_OUT4		2
+#define FUNC_PER2_HOSTSS0_PORT80_DATA_OUT5		2
+#define FUNC_PER2_HOSTSS0_PORT80_DATA_OUT6		2
+#define FUNC_PER2_HOSTSS0_PORT80_DATA_OUT7		2
+#define FUNC_PER2_HOSTSS1_PORT80_DATA_OUT0		3
+#define FUNC_PER2_HOSTSS1_PORT80_DATA_OUT1		3
+#define FUNC_PER2_HOSTSS1_PORT80_DATA_OUT2		3
+#define FUNC_PER2_HOSTSS1_PORT80_DATA_OUT3		3
+#define FUNC_PER2_HOSTSS1_PORT80_DATA_OUT4		3
+#define FUNC_PER2_HOSTSS1_PORT80_DATA_OUT5		3
+#define FUNC_PER2_HOSTSS1_PORT80_DATA_OUT6		3
+#define FUNC_PER2_HOSTSS1_PORT80_DATA_OUT7		3
+
+/* pinctrl_per2pok function selection */
+#define FUNC_PER2POK_PWM0_CHANNEL0			0
+#define FUNC_PER2POK_PWM0_CHANNEL1			0
+#define FUNC_PER2POK_PWM0_CHANNEL2			0
+#define FUNC_PER2POK_PWM0_CHANNEL3			0
+#define FUNC_PER2POK_PWM0_CHANNEL4			0
+#define FUNC_PER2POK_PWM0_CHANNEL5			0
+#define FUNC_PER2POK_PWM0_CHANNEL6			0
+#define FUNC_PER2POK_PWM0_CHANNEL7			0
+
+#define FUNC_PER2POK_CAN0_TXD				1
+#define FUNC_PER2POK_CAN0_RXD				1
+#define FUNC_PER2POK_CAN0_STBY				1
+#define FUNC_PER2POK_CAN1_TXD				1
+#define FUNC_PER2POK_CAN1_RXD				1
+#define FUNC_PER2POK_CAN1_STBY				1
+#define FUNC_PER2POK_GPIO_PASSTHRU1_IN			1
+#define FUNC_PER2POK_GPIO_PASSTHRU1_OUT			1
+#define FUNC_PER2POK_GPIO_PASSTHRU2_IN			1
+#define FUNC_PER2POK_GPIO_PASSTHRU2_OUT			1
+#define FUNC_PER2POK_GPIO10				1
+#define FUNC_PER2POK_GPIO11				1
+#define FUNC_PER2POK_GPIO12				1
+#define FUNC_PER2POK_GPIO13				1
+#define FUNC_PER2POK_GPIO14				1
+#define FUNC_PER2POK_GPIO15				1
+#define FUNC_PER2POK_GPIO16				1
+#define FUNC_PER2POK_GPIO17				1
+
+#define FUNC_PER2POK_GPIO_PASSTHRU3_IN			2
+#define FUNC_PER2POK_GPIO_PASSTHRU3_OUT			2
+#define FUNC_PER2POK_HOSTSS0_PORT80_DATA_OUT0		2
+#define FUNC_PER2POK_HOSTSS0_PORT80_DATA_OUT1		2
+#define FUNC_PER2POK_HOSTSS0_PORT80_DATA_OUT2		2
+#define FUNC_PER2POK_HOSTSS0_PORT80_DATA_OUT3		2
+#define FUNC_PER2POK_HOSTSS0_PORT80_DATA_OUT4		2
+#define FUNC_PER2POK_HOSTSS0_PORT80_DATA_OUT5		2
+#define FUNC_PER2POK_HOSTSS0_PORT80_DATA_OUT6		2
+#define FUNC_PER2POK_HOSTSS0_PORT80_DATA_OUT7		2
+
+#define FUNC_PER2POK_HOSTSS1_PORT80_DATA_OUT0		3
+#define FUNC_PER2POK_HOSTSS1_PORT80_DATA_OUT1		3
+#define FUNC_PER2POK_HOSTSS1_PORT80_DATA_OUT2		3
+#define FUNC_PER2POK_HOSTSS1_PORT80_DATA_OUT3		3
+#define FUNC_PER2POK_HOSTSS1_PORT80_DATA_OUT4		3
+#define FUNC_PER2POK_HOSTSS1_PORT80_DATA_OUT5		3
+#define FUNC_PER2POK_HOSTSS1_PORT80_DATA_OUT6		3
+#define FUNC_PER2POK_HOSTSS1_PORT80_DATA_OUT7		3
+
+/* pinctrl_per3 function selection */
+#define FUNC_PER3_GMAC0_MDC				1
+#define FUNC_PER3_GMAC0_MDIO				1
+#define FUNC_PER3_GMAC0_RMII_RCLKI			1
+#define FUNC_PER3_GMAC0_RMII_RCLKO			1
+#define FUNC_PER3_GMAC0_RMII_CRSDV			1
+#define FUNC_PER3_GMAC0_RMII_PHY_RXD0			1
+#define FUNC_PER3_GMAC0_RMII_PHY_RXD1			1
+#define FUNC_PER3_GMAC0_RMII_TXEN			1
+#define FUNC_PER3_GMAC0_RMII_PHY_TXD0			1
+#define FUNC_PER3_GMAC0_RMII_PHY_TXD1			1
+
+/* pinctrl_adc0 function selection */
+#define FUNC_ADC1_VIN0					1
+#define FUNC_ADC1_VIN1					1
+#define FUNC_ADC1_VIN2					1
+#define FUNC_ADC1_VIN3					1
+#define FUNC_ADC1_VIN4					1
+#define FUNC_ADC1_VIN5					1
+#define FUNC_ADC1_VIN6					1
+#define FUNC_ADC1_VIN7					1
+
+#define FUNC_SMB8_ALT_A					2
+#define FUNC_SMB9_ALT_A					2
+#define FUNC_SMB10_ALT_A				2
+#define FUNC_SMB11_ALT_A				2
+#define FUNC_SMB12_ALT_A				2
+#define FUNC_SMB13_ALT_A				2
+#define FUNC_SMB14_ALT_A				2
+#define FUNC_SMB15_ALT_A				2
+
+#define FUNC_ADC1_PORT80_0_HOST0			3
+#define FUNC_ADC1_PORT80_1_HOST0			3
+#define FUNC_ADC1_PORT80_2_HOST0			3
+#define FUNC_ADC1_PORT80_3_HOST0			3
+#define FUNC_ADC1_PORT80_4_HOST0			3
+#define FUNC_ADC1_PORT80_5_HOST0			3
+#define FUNC_ADC1_PORT80_6_HOST0			3
+#define FUNC_ADC1_PORT80_7_HOST0			3
+
+/* pinctrl_adc1 function selection */
+#define FUNC_ADC2_VIN0					1
+#define FUNC_ADC2_VIN1					1
+#define FUNC_ADC2_VIN2					1
+#define FUNC_ADC2_VIN3					1
+#define FUNC_ADC2_VIN4					1
+#define FUNC_ADC2_VIN5					1
+#define FUNC_ADC2_VIN6					1
+#define FUNC_ADC2_VIN7					1
+
+#define FUNC_ADC2_PORT80_0_HOST1			2
+#define FUNC_ADC2_PORT80_1_HOST1			2
+#define FUNC_ADC2_PORT80_2_HOST1			2
+#define FUNC_ADC2_PORT80_3_HOST1			2
+#define FUNC_ADC2_PORT80_4_HOST1			2
+#define FUNC_ADC2_PORT80_5_HOST1			2
+#define FUNC_ADC2_PORT80_6_HOST1			2
+#define FUNC_ADC2_PORT80_7_HOST1			2
+
+#define FUNC_ADC2_SCAP_TRIG0_B				3
+#define FUNC_ADC2_SCAP_TRIG1_B				3
+
+/* pinctrl_emmc function selection */
+#define FUNC_EMMC_CLK					1
+#define FUNC_EMMC_RST_N					1
+#define FUNC_EMMC_CMD					1
+#define FUNC_EMMC_DQS					1
+#define FUNC_EMMC_DATA0					1
+#define FUNC_EMMC_DATA1					1
+#define FUNC_EMMC_DATA2					1
+#define FUNC_EMMC_DATA3					1
+#define FUNC_EMMC_DATA4					1
+#define FUNC_EMMC_DATA5					1
+#define FUNC_EMMC_DATA6					1
+#define FUNC_EMMC_DATA7					1
+
+/* pinctrl_vga function selection */
+#define FUNC_VGA_VGAHS					0
+#define FUNC_VGA_VGAVS					0
+#define FUNC_VGA_DDCCLK					0
+#define FUNC_VGA_DDCDAT					0
+
+#define FUNC_VGA_GPIO_I0				1
+#define FUNC_VGA_GPIO_I1				1
+#define FUNC_VGA_GPIO_I2				1
+#define FUNC_VGA_GPIO_I3				1
+
+/* gpio func sel value */
+#define FUNC_SEL0_GPIO					0
+#define FUNC_SEL1_GPIO					1
+
+/* vref value */
+#define JHB100_PINVREF_3_3V				0
+#define JHB100_PINVREF_2_5V				1
+#define JHB100_PINVREF_1_8V				2
+
+#endif
diff --git a/arch/riscv/dts/jhb100-reserved-mem.dtsi b/arch/riscv/dts/jhb100-reserved-mem.dtsi
new file mode 100644
index 00000000000..e94ad08734f
--- /dev/null
+++ b/arch/riscv/dts/jhb100-reserved-mem.dtsi
@@ -0,0 +1,210 @@
+// SPDX-License-Identifier: GPL-2.0 OR MIT
+/*
+ * Copyright (c) 2025 StarFive Technology Co., Ltd.
+ */
+
+/* Add reserved memory region dedicated for SCP usage. */
+scp_buffer_cache: scp_buffer@43c00000 {
+    reg = <0x0 0x43c00000 0x0 0x400000>;
+    no-map;
+};
+
+scp_buffer_uncache: scp_buffer@403c00000 {
+    reg = <0x4 0x03c00000 0x0 0x400000>;
+    no-map;
+};
+
+/*
+ * eSPI & MMBI dma accesses uncached address.
+ * Also need to reserve corresponding cache addresses,
+ * so that kernel will not manage them.
+ * There is only one adderss remap window for eSPI memory accessing,
+ * so espi drive merges the reserved memory ranges
+ * of MMBI over eSPI (1st 4MB) & eSPI memory cycle access(2nd 4MB).
+ * The size of eSPI remap window must be power of 2.
+ */
+espi0_mmbi_buffer_cache: mmbi_buffer@44000000 {
+	reg = <0x0 0x44000000 0x0 0x400000>;
+	alignment = <0x0 0x800000>;
+	no-map;
+};
+
+espi0_mmbi_buffer_uncache: mmbi_buffer@404000000 {
+	reg = <0x4 0x04000000 0x0 0x400000>;
+	alignment = <0x0 0x800000>;
+	no-map;
+};
+
+espi0_perif_mem_cache: espi0-slave@44400000 {
+	reg = <0x0 0x44400000 0x0 0x400000>;
+	no-map;
+};
+
+espi0_perif_mem_uncache: espi0-slave@404400000 {
+	reg = <0x4 0x04400000 0x0 0x400000>;
+	no-map;
+};
+
+pcie0_mmbi_buffer_cache: pf6_mmbi_buffer@44800000 {
+	reg = <0x0 0x44800000 0x0 0x400000>;
+	alignment = <0x0 0x100000>;
+	no-map;
+};
+
+pcie0_mmbi_buffer_uncache: pf6_mmbi_buffer@404800000 {
+	reg = <0x4 0x04800000 0x0 0x400000>;
+	alignment = <0x0 0x100000>;
+	no-map;
+};
+
+llgpo0_backup: llgpo0@44c01000 {
+	reg = <0x0 0x44c01000 0x0 0x1000>;
+	no-map;
+};
+
+nlgpo0_backup: nlgpo0@44c02000 {
+	reg = <0x0 0x44c02000 0x0 0x1000>;
+	no-map;
+};
+
+llgpo1_backup: llgpo1@44c03000 {
+	reg = <0x0 0x44c03000 0x0 0x1000>;
+	no-map;
+};
+
+nlgpo1_backup: nlgpo1@44c04000 {
+	reg = <0x0 0x44c04000 0x0 0x1000>;
+	no-map;
+};
+
+pcie0_hdma_mem_cache: pf0_hdma_memory@45000000 {
+	reg = <0x0 0x45000000 0x0 0x1000000>;
+	alignment = <0x0 0x1000000>;
+	no-map;
+};
+
+pcie0_hdma_mem_uncache: pf0_hdma_memory@405000000 {
+	reg = <0x4 0x05000000 0x0 0x1000000>;
+	alignment = <0x0 0x1000000>;
+	no-map;
+};
+
+pcie0_media_mem_cache: pf1_media_memory@48000000 {
+	reg = <0x0 0x48000000 0x0 0x4000000>;
+	alignment = <0x0 0x4000000>;
+	no-map;
+};
+
+pcie0_media_mem_uncache: pf1_media_memory@408000000 {
+	reg = <0x4 0x08000000 0x0 0x4000000>;
+	alignment = <0x0 0x4000000>;
+	no-map;
+};
+
+/*
+ * As the ATU configuration required the dest_addr to keep align
+ * with its size, the first reg below required to be aligned with
+ * 0x2000000 too.
+ */
+pcie0_user_mem_cache: pf5_user_memory@4c000000 {
+	reg = <0x0 0x4c000000 0x0 0x2000000>,
+		<0x0 0x4e000000 0x0 0x100000>,
+		<0x0 0x4e100000 0x0 0x100000>;
+	alignment = <0x0 0x100000>;
+	no-map;
+};
+
+pcie0_user_mem_uncache: pf5_user_memory@40c000000 {
+	reg = <0x4 0x0c000000 0x0 0x2000000>,
+		<0x4 0x0e000000 0x0 0x100000>,
+		<0x4 0x0e100000 0x0 0x100000>;
+	alignment = <0x0 0x100000>;
+	no-map;
+};
+
+ramoops@4e200000 {
+	compatible = "ramoops";
+	reg = <0x0 0x4e200000 0x0 0xc0000>;
+	record-size = <0x20000>;
+	console-size = <0x20000>;
+	pmsg-size = <0x20000>;
+};
+
+espi1_mmbi_buffer_cache: mmbi_buffer@5a800000 {
+	reg = <0x0 0x5a800000 0x0 0x400000>;
+	alignment = <0x0 0x800000>;
+	no-map;
+};
+
+espi1_mmbi_buffer_uncache: mmbi_buffer@41a800000 {
+	reg = <0x4 0x1a800000 0x0 0x400000>;
+	alignment = <0x0 0x800000>;
+	no-map;
+};
+
+espi1_perif_mem_cache: espi0-slave@5ac00000 {
+	reg = <0x0 0x5ac00000 0x0 0x400000>;
+	no-map;
+};
+
+espi1_perif_mem_uncache: espi0-slave@41ac00000 {
+	reg = <0x4 0x1ac00000 0x0 0x400000>;
+	no-map;
+};
+
+pcie1_mmbi_buffer_cache: pf6_mmbi_buffer@5b000000 {
+	reg = <0x0 0x5b000000 0x0 0x400000>;
+	alignment = <0x0 0x400000>;
+	no-map;
+};
+
+pcie1_mmbi_buffer_uncache: pf6_mmbi_buffer@41b000000 {
+	reg = <0x4 0x1b000000 0x0 0x400000>;
+	alignment = <0x0 0x400000>;
+	no-map;
+};
+
+pcie1_media_mem_cache: pf1_media_memory@5c000000 {
+	reg = <0x0 0x5c000000 0x0 0x4000000>;
+	alignment = <0x0 0x4000000>;
+	no-map;
+};
+
+pcie1_media_mem_uncache: pf1_media_memory@41c000000 {
+	reg = <0x4 0x1c000000 0x0 0x4000000>;
+	alignment = <0x0 0x4000000>;
+	no-map;
+};
+
+pcie1_hdma_mem_cache: pf0_hdma_memory@60000000 {
+	reg = <0x0 0x60000000 0x0 0x1000000>;
+	alignment = <0x0 0x1000000>;
+	no-map;
+};
+
+pcie1_hdma_mem_uncache: pf0_hdma_memory@420000000 {
+	reg = <0x4 0x20000000 0x0 0x1000000>;
+	alignment = <0x0 0x1000000>;
+	no-map;
+};
+
+/*
+ * As the ATU configuration required the dest_addr to keep align
+ * with its size, the first reg below required to be aligned with
+ * 0x2000000 too.
+ */
+pcie1_user_mem_cache: pf5_user_memory@62000000 {
+	reg = <0x0 0x62000000 0x0 0x2000000>,
+		<0x0 0x64000000 0x0 0x100000>,
+		<0x0 0x64100000 0x0 0x100000>;
+	alignment = <0x0 0x100000>;
+	no-map;
+};
+
+pcie1_user_mem_uncache: pf5_user_memory@422000000 {
+	reg = <0x4 0x22000000 0x0 0x2000000>,
+		<0x4 0x24000000 0x0 0x100000>,
+		<0x4 0x24100000 0x0 0x100000>;
+	alignment = <0x0 0x100000>;
+	no-map;
+};
diff --git a/arch/riscv/dts/jhb100.dtsi b/arch/riscv/dts/jhb100.dtsi
new file mode 100644
index 00000000000..d3ca5d7300e
--- /dev/null
+++ b/arch/riscv/dts/jhb100.dtsi
@@ -0,0 +1,867 @@
+// SPDX-License-Identifier: GPL-2.0 OR MIT
+/*
+ * Copyright (c) 2024 StarFive Technology Co., Ltd.
+ */
+
+/dts-v1/;
+#include <dt-bindings/clock/starfive,jhb100-crg.h>
+#include <dt-bindings/reset/starfive,jhb100-crg.h>
+#include "jhb100-pinfunc.h"
+
+/ {
+	compatible = "starfive,jhb100";
+	#address-cells = <2>;
+	#size-cells = <2>;
+
+	cpus {
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		cpu0: cpu@0 {
+			compatible = "starfive,dubhe-70", "riscv";
+			riscv,isa = "rv64imafdcbh";
+			riscv,isa-base = "rv64i";
+			riscv,isa-extensions = "i", "m", "a", "f", "d", "c", "b", "zba", "zbb",
+					       "zbc", "zbs", "zicbom", "zicbop", "zicboz", "zicntr",
+					       "zicond", "zicsr", "zifencei", "zihintpause",
+					       "zihpm", "svinval", "svnapot", "sscofpmf";
+			riscv,cbom-block-size = <64>;
+			riscv,cbop-block-size = <64>;
+			riscv,cboz-block-size = <64>;
+			d-cache-block-size = <64>;
+			d-cache-sets = <512>;
+			d-cache-size = <32768>;
+			d-tlb-sets = <1>;
+			d-tlb-size = <16>;
+			device_type = "cpu";
+			i-cache-block-size = <64>;
+			i-cache-sets = <512>;
+			i-cache-size = <32768>;
+			i-tlb-sets = <1>;
+			i-tlb-size = <24>;
+			mmu-type = "riscv,sv48";
+			next-level-cache = <&l2c0>;
+			reg = <0x0>;
+			tlb-split;
+
+			cpu0_intc: interrupt-controller {
+				compatible = "riscv,cpu-intc";
+				interrupt-controller;
+				#interrupt-cells = <1>;
+			};
+		};
+
+		cpu1: cpu@1 {
+			compatible = "starfive,dubhe-70", "riscv";
+			riscv,isa = "rv64imafdcbh";
+			riscv,isa-base = "rv64i";
+			riscv,isa-extensions = "i", "m", "a", "f", "d", "c", "b", "zba", "zbb",
+					       "zbc", "zbs", "zicbom", "zicbop", "zicboz", "zicntr",
+					       "zicond", "zicsr", "zifencei", "zihintpause",
+					       "zihpm", "svinval", "svnapot", "sscofpmf";
+			riscv,cbom-block-size = <64>;
+			riscv,cbop-block-size = <64>;
+			riscv,cboz-block-size = <64>;
+			d-cache-block-size = <64>;
+			d-cache-sets = <512>;
+			d-cache-size = <32768>;
+			d-tlb-sets = <1>;
+			d-tlb-size = <16>;
+			device_type = "cpu";
+			i-cache-block-size = <64>;
+			i-cache-sets = <512>;
+			i-cache-size = <32768>;
+			i-tlb-sets = <1>;
+			i-tlb-size = <24>;
+			mmu-type = "riscv,sv48";
+			next-level-cache = <&l2c1>;
+			reg = <0x1>;
+			tlb-split;
+
+			cpu1_intc: interrupt-controller {
+				compatible = "riscv,cpu-intc";
+				interrupt-controller;
+				#interrupt-cells = <1>;
+			};
+		};
+
+		cpu2: cpu@2 {
+			compatible = "starfive,dubhe-70", "riscv";
+			riscv,isa = "rv64imafdcbh";
+			riscv,isa-base = "rv64i";
+			riscv,isa-extensions = "i", "m", "a", "f", "d", "c", "b", "zba", "zbb",
+					       "zbc", "zbs", "zicbom", "zicbop", "zicboz", "zicntr",
+					       "zicond", "zicsr", "zifencei", "zihintpause",
+					       "zihpm", "svinval", "svnapot", "sscofpmf";
+			riscv,cbom-block-size = <64>;
+			riscv,cbop-block-size = <64>;
+			riscv,cboz-block-size = <64>;
+			d-cache-block-size = <64>;
+			d-cache-sets = <512>;
+			d-cache-size = <32768>;
+			d-tlb-sets = <1>;
+			d-tlb-size = <16>;
+			device_type = "cpu";
+			i-cache-block-size = <64>;
+			i-cache-sets = <512>;
+			i-cache-size = <32768>;
+			i-tlb-sets = <1>;
+			i-tlb-size = <24>;
+			mmu-type = "riscv,sv48";
+			next-level-cache = <&l2c2>;
+			reg = <0x2>;
+			tlb-split;
+
+			cpu2_intc: interrupt-controller {
+				compatible = "riscv,cpu-intc";
+				interrupt-controller;
+				#interrupt-cells = <1>;
+			};
+		};
+
+		cpu3: cpu@3 {
+			compatible = "starfive,dubhe-70", "riscv";
+			riscv,isa = "rv64imafdcbh";
+			riscv,isa-base = "rv64i";
+			riscv,isa-extensions = "i", "m", "a", "f", "d", "c", "b", "zba", "zbb",
+					       "zbc", "zbs", "zicbom", "zicbop", "zicboz", "zicntr",
+					       "zicond", "zicsr", "zifencei", "zihintpause",
+					       "zihpm", "svinval", "svnapot", "sscofpmf";
+			riscv,cbom-block-size = <64>;
+			riscv,cbop-block-size = <64>;
+			riscv,cboz-block-size = <64>;
+			d-cache-block-size = <64>;
+			d-cache-sets = <512>;
+			d-cache-size = <32768>;
+			d-tlb-sets = <1>;
+			d-tlb-size = <16>;
+			device_type = "cpu";
+			i-cache-block-size = <64>;
+			i-cache-sets = <512>;
+			i-cache-size = <32768>;
+			i-tlb-sets = <1>;
+			i-tlb-size = <24>;
+			mmu-type = "riscv,sv48";
+			next-level-cache = <&l2c3>;
+			reg = <0x3>;
+			tlb-split;
+
+			cpu3_intc: interrupt-controller {
+				compatible = "riscv,cpu-intc";
+				interrupt-controller;
+				#interrupt-cells = <1>;
+			};
+		};
+
+		cpu-map {
+			cluster0 {
+				core0 {
+					cpu = <&cpu0>;
+				};
+			};
+
+			cluster1 {
+				core0 {
+					cpu = <&cpu1>;
+				};
+			};
+
+			cluster2 {
+				core0 {
+					cpu = <&cpu2>;
+				};
+			};
+
+			cluster3 {
+				core0 {
+					cpu = <&cpu3>;
+				};
+			};
+		};
+
+		l2c0: cache-controller-0 {
+			compatible = "cache";
+			cache-block-size = <64>;
+			cache-level = <2>;
+			cache-sets = <2048>;
+			cache-size = <0x20000>;
+			cache-unified;
+			next-level-cache = <&l3_cache>;
+		};
+
+		l2c1: cache-controller-1 {
+			compatible = "cache";
+			cache-block-size = <64>;
+			cache-level = <2>;
+			cache-sets = <2048>;
+			cache-size = <0x20000>;
+			cache-unified;
+			next-level-cache = <&l3_cache>;
+		};
+
+		l2c2: cache-controller-2 {
+			compatible = "cache";
+			cache-block-size = <64>;
+			cache-level = <2>;
+			cache-sets = <2048>;
+			cache-size = <0x20000>;
+			cache-unified;
+			next-level-cache = <&l3_cache>;
+		};
+
+		l2c3: cache-controller-3 {
+			compatible = "cache";
+			cache-block-size = <64>;
+			cache-level = <2>;
+			cache-sets = <2048>;
+			cache-size = <0x20000>;
+			cache-unified;
+			next-level-cache = <&l3_cache>;
+		};
+
+		l3_cache: cache-controller-4 {
+			compatible = "cache";
+			cache-block-size = <64>;
+			cache-level = <3>;
+			cache-sets = <1024>;
+			cache-size = <0x20000>;
+			cache-unified;
+		};
+	};
+
+	pmu {
+		compatible = "riscv,pmu";
+		interrupts-extended = <&cpu0_intc 13>, <&cpu1_intc 13>,
+				      <&cpu2_intc 13>, <&cpu3_intc 13>;
+
+		riscv,event-to-mhpmevent = <0x00005 0x0000 0xA>,
+					   <0x00006 0x0000 0xB>,
+					   <0x00008 0x0000 0x10>,
+					   <0x00009 0x0000 0xF>,
+					   <0x10000 0x0000 0x19>,
+					   <0x10001 0x0000 0x1A>,
+					   <0x10002 0x0000 0x1B>,
+					   <0x10003 0x0000 0x1C>,
+					   <0x10008 0x0000 0x8>,
+					   <0x10009 0x0000 0x9>,
+					   <0x1000C 0x0000 0x9E>,
+					   <0x1000D 0x0000 0x9F>,
+					   <0x10010 0x0000 0x1D>,
+					   <0x10011 0x0000 0x1E>,
+					   <0x10012 0x0000 0x1F>,
+					   <0x10013 0x0000 0x20>,
+					   <0x10014 0x0000 0x21>,
+					   <0x10018 0x0000 0x17>,
+					   <0x10019 0x0000 0x18>,
+					   <0x10020 0x0000 0x8>,
+					   <0x10021 0x0000 0x7>;
+
+		riscv,event-to-mhpmcounters = <0x00005 0x00006 0x00007FF8>,
+					      <0x00008 0x00009 0x00007FF8>,
+					      <0x10000 0x10003 0x00007FF8>,
+					      <0x10008 0x10009 0x00007FF8>,
+					      <0x1000C 0x1000D 0x00007FF8>,
+					      <0x10010 0x10014 0x00007FF8>,
+					      <0x10018 0x10019 0x00007FF8>,
+					      <0x10020 0x10021 0x00007FF8>;
+
+		riscv,raw-event-to-mhpmcounters =
+			<0x00 0x00 0xFFFFFFFF 0xFFFFFFE0 0x00007FF8>,	/* Event ID 1-31 */
+			<0x00 0x20 0xFFFFFFFF 0xFFFFFFFE 0x00007FF8>,	/* Event ID 32-33 */
+			<0x00 0x22 0xFFFFFFFF 0xFFFFFF22 0x00007FF8>;	/* Event ID 34 */
+	};
+
+	osc: osc {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-frequency = <25000000>;
+	};
+
+	pll0: pll0 {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-frequency = <2400000000>;
+	};
+
+	pll1: pll1 {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-frequency = <1000000000>;
+	};
+
+	per2_gmac2_rgmii_rx: per2-gmac2-rgmii-rx {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-frequency = <125000000>;
+	};
+
+	per2_gmac2_rmii_ref: per2-gmac2-rmii-ref {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-frequency = <50000000>;
+	};
+
+	per2_gmac3_sgmii_tx: per2-gmac3-sgmii-tx {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-frequency = <125000000>;
+	};
+
+	per2_gmac3_sgmii_rx: per2-gmac3-sgmii-rx {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-frequency = <125000000>;
+	};
+
+	per3_gmac0_rmii_rclki: per3-gmac0-rmii-rclki {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-frequency = <50000000>;
+	};
+
+	per3_gmac1_sgmii_tx: per3-gmac1-sgmii-tx {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-frequency = <125000000>;
+	};
+
+	per3_gmac1_sgmii_rx: per3-gmac1-sgmii-rx {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-frequency = <125000000>;
+	};
+
+	pvt_aon: pvt-aon {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-frequency = <100000000>;
+	};
+
+	soc {
+		compatible = "simple-bus";
+		interrupt-parent = <&plic>;
+		#address-cells = <2>;
+		#size-cells = <2>;
+		dma-ranges;
+		ranges;
+
+		clint: clint@2000000 {
+			compatible = "starfive,jhb100-clint", "sifive,clint0";
+			reg = <0x0 0x02000000 0x0 0x10000>;
+			interrupts-extended = <&cpu0_intc 3>, <&cpu0_intc 7>,
+					      <&cpu1_intc 3>, <&cpu1_intc 7>,
+					      <&cpu2_intc 3>, <&cpu2_intc 7>,
+					      <&cpu3_intc 3>, <&cpu3_intc 7>;
+		};
+
+		plic: interrupt-controller@c000000 {
+			#interrupt-cells = <1>;
+			compatible = "starfive,jhb100-plic", "sifive,plic-1.0.0";
+			reg = <0x0 0x0c000000 0x0 0x4000000>;
+			riscv,ndev = <400>;
+			interrupt-controller;
+			interrupts-extended = <&cpu0_intc 11>, <&cpu0_intc 9>,
+					      <&cpu1_intc 11>, <&cpu1_intc 9>,
+					      <&cpu2_intc 11>, <&cpu2_intc 9>,
+					      <&cpu3_intc 11>, <&cpu3_intc 9>;
+		};
+
+		bus_nioc: bus_nioc {
+			compatible = "simple-bus";
+			#address-cells = <2>;
+			#size-cells = <2>;
+			dma-noncoherent;
+			dma-ranges = <0x4 0x00000000 0x0 0x40000000 0x2 0x0>,
+				     <0x4 0x00000000 0x4 0x00000000 0x2 0x0>;
+			ranges;
+
+			voutcrg: clock-controller@11134000 {
+				compatible = "starfive,jhb100-voutcrg";
+				reg = <0x0 0x11134000 0x0 0x1000>;
+				clocks = <&sys0crg JHB100_SYS0CLK_VOUT_600>,
+					 <&sys1crg JHB100_SYS1CLK_VOUT_100>,
+					 <&sys1crg JHB100_SYS1CLK_VOUT_PIX0>,
+					 <&sys1crg JHB100_SYS1CLK_VOUT_PIX1>;
+				clock-names = "vout_600", "vout_100",
+					      "vout_pix0", "vout_pix1";
+				#clock-cells = <1>;
+				#reset-cells = <1>;
+			};
+
+			usbcrg: clock-controller@11834000 {
+				compatible = "starfive,jhb100-usbcrg";
+				reg = <0x0 0x11834000 0x0 0x1000>;
+				clocks = <&sys0crg JHB100_SYS0CLK_BMCUSB_600>,
+					 <&sys0crg JHB100_SYS0CLK_BMCUSB_200>;
+				clock-names = "usb_600", "usb_200";
+				#clock-cells = <1>;
+				#reset-cells = <1>;
+			};
+
+			uart4: serial@11980000 {
+				compatible = "snps,dw-apb-uart";
+				reg = <0x0 0x11980000 0x0 0x100>;
+				clocks = <&per0crg JHB100_PER0CLK_SCLK_UART4>,
+					<&per0crg JHB100_PER0CLK_APB_UART4>;
+				clock-names = "baudclk", "apb_pclk";
+				resets = <&per0crg JHB100_PER0RST_MAIN_RSTN_UART4>;
+				interrupt-parent = <&intc>;
+				interrupts = <24>;
+				reg-io-width = <4>;
+				reg-shift = <2>;
+				status = "disabled";
+			};
+
+			uart5: serial@11981000 {
+				compatible = "snps,dw-apb-uart";
+				reg = <0x0 0x11981000 0x0 0x400>;
+				clocks = <&per0crg JHB100_PER0CLK_SCLK_UART5>,
+					<&per0crg JHB100_PER0CLK_APB_UART5>;
+				clock-names = "baudclk", "apb_pclk";
+				resets = <&per0crg JHB100_PER0RST_MAIN_RSTN_UART5>;
+				interrupt-parent = <&intc>;
+				interrupts = <25>;
+				reg-io-width = <4>;
+				reg-shift = <2>;
+				status = "disabled";
+			};
+
+			uart6: serial@11982000 {
+				compatible = "snps,dw-apb-uart";
+				reg = <0x0 0x11982000 0x0 0x400>;
+				clocks = <&per0crg JHB100_PER0CLK_SCLK_UART6>,
+					<&per0crg JHB100_PER0CLK_APB_UART6>;
+				clock-names = "baudclk", "apb_pclk";
+				resets = <&per0crg JHB100_PER0RST_MAIN_RSTN_UART6>;
+				interrupt-parent = <&intc>;
+				interrupts = <26>;
+				reg-io-width = <4>;
+				reg-shift = <2>;
+				status = "disabled";
+			};
+
+			uart7: serial@11983000 {
+				compatible = "snps,dw-apb-uart";
+				reg = <0x0 0x11983000 0x0 0x400>;
+				clocks = <&per0crg JHB100_PER0CLK_SCLK_UART7>,
+					<&per0crg JHB100_PER0CLK_APB_UART7>;
+				clock-names = "baudclk", "apb_pclk";
+				resets = <&per0crg JHB100_PER0RST_MAIN_RSTN_UART7>;
+				interrupt-parent = <&intc>;
+				interrupts = <27>;
+				reg-io-width = <4>;
+				reg-shift = <2>;
+				status = "disabled";
+			};
+
+			uart8: serial@11984000 {
+				compatible = "snps,dw-apb-uart";
+				reg = <0x0 0x11984000 0x0 0x400>;
+				clocks = <&per0crg JHB100_PER0CLK_SCLK_UART8>,
+					<&per0crg JHB100_PER0CLK_APB_UART8>;
+				clock-names = "baudclk", "apb_pclk";
+				resets = <&per0crg JHB100_PER0RST_MAIN_RSTN_UART8>;
+				interrupt-parent = <&intc>;
+				interrupts = <28>;
+				reg-io-width = <4>;
+				reg-shift = <2>;
+				status = "disabled";
+			};
+
+			uart9: serial@11985000 {
+				compatible = "snps,dw-apb-uart";
+				reg = <0x0 0x11985000 0x0 0x400>;
+				clocks = <&per0crg JHB100_PER0CLK_SCLK_UART9>,
+					<&per0crg JHB100_PER0CLK_APB_UART9>;
+				clock-names = "baudclk", "apb_pclk";
+				resets = <&per0crg JHB100_PER0RST_MAIN_RSTN_UART9>;
+				interrupt-parent = <&intc>;
+				interrupts = <29>;
+				reg-io-width = <4>;
+				reg-shift = <2>;
+				status = "disabled";
+			};
+
+			uart10: serial@11986000 {
+				compatible = "snps,dw-apb-uart";
+				reg = <0x0 0x11986000 0x0 0x400>;
+				clocks = <&per0crg JHB100_PER0CLK_SCLK_UART10>,
+					<&per0crg JHB100_PER0CLK_APB_UART10>;
+				clock-names = "baudclk", "apb_pclk";
+				resets = <&per0crg JHB100_PER0RST_MAIN_RSTN_UART10>;
+				interrupt-parent = <&intc>;
+				interrupts = <30>;
+				reg-io-width = <4>;
+				reg-shift = <2>;
+				status = "disabled";
+			};
+
+			uart11: serial@11987000 {
+				compatible = "snps,dw-apb-uart";
+				reg = <0x0 0x11987000 0x0 0x400>;
+				clocks = <&per0crg JHB100_PER0CLK_SCLK_UART11>,
+					<&per0crg JHB100_PER0CLK_APB_UART11>;
+				clock-names = "baudclk", "apb_pclk";
+				resets = <&per0crg JHB100_PER0RST_MAIN_RSTN_UART11>;
+				interrupt-parent = <&intc>;
+				interrupts = <31>;
+				reg-io-width = <4>;
+				reg-shift = <2>;
+				status = "disabled";
+			};
+
+			uart12: serial@11988000 {
+				compatible = "snps,dw-apb-uart";
+				reg = <0x0 0x11988000 0x0 0x400>;
+				clocks = <&per0crg JHB100_PER0CLK_SCLK_UART12>,
+					<&per0crg JHB100_PER0CLK_APB_UART12>;
+				clock-names = "baudclk", "apb_pclk";
+				resets = <&per0crg JHB100_PER0RST_MAIN_RSTN_UART12>;
+				interrupt-parent = <&intc>;
+				interrupts = <32>;
+				reg-io-width = <4>;
+				reg-shift = <2>;
+				status = "disabled";
+			};
+
+			uart13: serial@11989000 {
+				compatible = "snps,dw-apb-uart";
+				reg = <0x0 0x11989000 0x0 0x400>;
+				clocks = <&per0crg JHB100_PER0CLK_SCLK_UART13>,
+					<&per0crg JHB100_PER0CLK_APB_UART13>;
+				clock-names = "baudclk", "apb_pclk";
+				resets = <&per0crg JHB100_PER0RST_MAIN_RSTN_UART13>;
+				interrupt-parent = <&intc>;
+				interrupts = <33>;
+				reg-io-width = <4>;
+				reg-shift = <2>;
+				status = "disabled";
+			};
+
+			uart14: serial@1198a000 {
+				compatible = "snps,dw-apb-uart";
+				reg = <0x0 0x1198a000 0x0 0x400>;
+				clocks = <&per0crg JHB100_PER0CLK_SCLK_UART14>,
+					<&per0crg JHB100_PER0CLK_APB_UART14>;
+				clock-names = "baudclk", "apb_pclk";
+				resets = <&per0crg JHB100_PER0RST_MAIN_RSTN_UART14>;
+				interrupt-parent = <&intc>;
+				interrupts = <34>;
+				reg-io-width = <4>;
+				reg-shift = <2>;
+				status = "disabled";
+			};
+
+			per0crg: clock-controller@11a08000 {
+				compatible = "starfive,jhb100-per0crg";
+				reg = <0x0 0x11a08000 0x0 0x1000>;
+				clocks = <&osc>,
+					 <&per0pll JHB100_PER0PLL_PLL6_OUT>,
+					 <&sys0crg JHB100_SYS0CLK_BMCPER0_400>,
+					 <&sys0crg JHB100_SYS0CLK_BMCPER0_800>,
+					 <&sys0crg JHB100_SYS0CLK_BMCPER0_600>,
+					 <&sys2crg JHB100_SYS2CLK_BMCPER0_200>;
+				clock-names = "osc", "pll6", "per0_400",
+					      "per0_800", "per0_600",
+					      "per0_200_init";
+				#clock-cells = <1>;
+				#reset-cells = <1>;
+			};
+
+			per0_syscon: syscon@11a09000 {
+				compatible = "starfive,jhb100-per0-syscon", "syscon",
+					     "simple-mfd";
+				reg = <0x0 0x11a09000 0x0 0x1000>;
+
+				per0pll: clock-controller {
+					compatible = "starfive,jhb100-per0-pll";
+					clocks = <&osc>;
+					#clock-cells = <1>;
+				};
+			};
+
+			pinctrl_per0: pinctrl@11a0a000 {
+				compatible = "starfive,jhb100-per0-pinctrl";
+				reg = <0x0 0x11a0a000 0x0 0x1000>;
+				resets = <&per0crg JHB100_PER0RST_GPIO_IOMUX_PRESETN>;
+				interrupts = <60>;
+				interrupt-controller;
+				#interrupt-cells = <2>;
+				gpio-controller;
+				#gpio-cells = <2>;
+				gpio-ranges = <&pinctrl_per0 0 0 60>;
+			};
+
+			per1crg: clock-controller@11b40000 {
+				compatible = "starfive,jhb100-per1crg";
+				reg = <0x0 0x11b40000 0x0 0x1000>;
+				clocks = <&per1pll JHB100_PER1PLL_PLL7_OUT>,
+					 <&sys0crg JHB100_SYS0CLK_BMCPER1_600>,
+					 <&sys0crg JHB100_SYS0CLK_BMCPER1_800>,
+					 <&sys2crg JHB100_SYS2CLK_BMCPER1_200>,
+					 <&sys2crg JHB100_SYS2CLK_BMCPER1_143>;
+				clock-names = "pll7", "per1_600",
+					      "per1_800", "per1_200",
+					      "per1_143";
+				#clock-cells = <1>;
+				#reset-cells = <1>;
+			};
+
+			per1_syscon: syscon@11b41000 {
+				compatible = "starfive,jhb100-per1-syscon", "syscon",
+					     "simple-mfd";
+				reg = <0x0 0x11b41000 0x0 0x1000>;
+
+				per1pll: clock-controller {
+					compatible = "starfive,jhb100-per1-pll";
+					clocks = <&osc>;
+					#clock-cells = <1>;
+				};
+			};
+
+			pinctrl_per1: pinctrl@11b42000 {
+				compatible = "starfive,jhb100-per1-pinctrl";
+				reg = <0x0 0x11b42000 0x0 0x800>;
+				resets = <&per1crg JHB100_PER1RST_IOMUX_PRESETN>;
+				interrupts = <61>;
+				interrupt-controller;
+				#interrupt-cells = <2>;
+				gpio-controller;
+				#gpio-cells = <2>;
+				gpio-ranges = <&pinctrl_per1 0 0 36>;
+			};
+
+			pinctrl_emmc: pinctrl@11b42800 {
+				compatible = "starfive,jhb100-emmc-pinctrl";
+				reg = <0x0 0x11b42800 0x0 0x800>,
+				      <0x0 0x11b00000 0x0 0x10000>;
+				interrupts = <119>;
+				interrupt-controller;
+				#interrupt-cells = <2>;
+				gpio-controller;
+				#gpio-cells = <2>;
+				gpio-ranges = <&pinctrl_emmc 0 0 12>;
+			};
+
+			per2crg: clock-controller@11bc0000 {
+				compatible = "starfive,jhb100-per2crg", "syscon";
+				reg = <0x0 0x11bc0000 0x0 0x1000>;
+				clocks = <&sys0crg JHB100_SYS0CLK_BMCPER2_600>,
+					 <&sys0crg JHB100_SYS0CLK_BMCPER2_400>,
+					 <&sys0crg JHB100_SYS0CLK_BMCPER2_125>,
+					 <&per2_gmac2_rgmii_rx>,
+					 <&per2_gmac2_rmii_ref>,
+					 <&per2_gmac3_sgmii_tx>,
+					 <&per2_gmac3_sgmii_rx>,
+					 <&osc>;
+				clock-names = "per2_600", "per2_400", "per2_125",
+					      "per2_gmac2_rgmii_rx",
+					      "per2_gmac2_rmii_ref",
+					      "per2_gmac3_sgmii_tx",
+					      "per2_gmac3_sgmii_rx",
+					      "osc";
+				#clock-cells = <1>;
+				#reset-cells = <1>;
+			};
+
+			pinctrl_per2: pinctrl@11bc2000 {
+				compatible = "starfive,jhb100-per2-pinctrl";
+				reg = <0x0 0x11bc2000 0x0 0x400>;
+				resets = <&per2crg JHB100_PER2RST_IOMUX_PRESETN>;
+				interrupts = <62>;
+				interrupt-controller;
+				#interrupt-cells = <2>;
+				gpio-controller;
+				#gpio-cells = <2>;
+				gpio-ranges = <&pinctrl_per2 0 0 31>;
+			};
+
+			pinctrl_per2pok: pinctrl@11bc2400 {
+				compatible = "starfive,jhb100-per2pok-pinctrl";
+				reg = <0x0 0x11bc2400 0x0 0x400>;
+				resets = <&per2crg JHB100_PER2RST_POK_IOMUX_PRESETN>;
+				interrupts = <63>;
+				interrupt-controller;
+				#interrupt-cells = <2>;
+				gpio-controller;
+				#gpio-cells = <2>;
+				gpio-ranges = <&pinctrl_per2pok 0 0 18>;
+			};
+
+			pinctrl_adc0: pinctrl@11bc2800 {
+				compatible = "starfive,jhb100-adc0-pinctrl";
+				reg = <0x0 0x11bc2800 0x0 0x400>;
+				clocks = <&per2crg JHB100_PER2CLK_MAIN_ICG_EN_ADC0>;
+				resets = <&per2crg JHB100_PER2RST_ADC0_IOMUX_PRESETN>,
+					 <&per2crg JHB100_PER2RST_ADC0_PRESETN>;
+				interrupts = <147>;
+				interrupt-controller;
+				#interrupt-cells = <2>;
+				gpio-controller;
+				#gpio-cells = <2>;
+				gpio-ranges = <&pinctrl_adc0 0 0 8>;
+			};
+
+			pinctrl_adc1: pinctrl@11bc2c00 {
+				compatible = "starfive,jhb100-adc1-pinctrl";
+				reg = <0x0 0x11bc2c00 0x0 0x400>;
+				clocks = <&per2crg JHB100_PER2CLK_MAIN_ICG_EN_ADC1>;
+				resets = <&per2crg JHB100_PER2RST_ADC1_IOMUX_PRESETN>,
+					 <&per2crg JHB100_PER2RST_ADC1_PRESETN>;
+				interrupts = <148>;
+				interrupt-controller;
+				#interrupt-cells = <2>;
+				gpio-controller;
+				#gpio-cells = <2>;
+				gpio-ranges = <&pinctrl_adc1 0 0 8>;
+			};
+
+			per3crg: clock-controller@11c40000 {
+				compatible = "starfive,jhb100-per3crg";
+				reg = <0x0 0x11c40000 0x0 0x1000>;
+				clocks = <&sys0crg JHB100_SYS0CLK_BMCPER3_600>,
+					 <&sys1crg JHB100_SYS1CLK_BMCPER3_100>,
+					 <&sys1crg JHB100_SYS1CLK_BMCPER3_125>,
+					 <&per3_gmac0_rmii_rclki>,
+					 <&per3_gmac1_sgmii_tx>,
+					 <&per3_gmac1_sgmii_rx>,
+					 <&osc>;
+				clock-names = "per3_600", "per3_100", "per3_125",
+					      "per3_gmac0_rmii_rclki",
+					      "per3_gmac1_sgmii_tx",
+					      "per3_gmac1_sgmii_rx",
+					      "osc";
+				#clock-cells = <1>;
+				#reset-cells = <1>;
+			};
+
+			pinctrl_per3: pinctrl@11c42000 {
+				compatible = "starfive,jhb100-per3-pinctrl";
+				reg = <0x0 0x11c42000 0x0 0x1000>;
+				resets = <&per3crg JHB100_PER3RST_IOMUX_PRESETN>;
+				interrupts = <64>;
+				interrupt-controller;
+				#interrupt-cells = <2>;
+				gpio-controller;
+				#gpio-cells = <2>;
+				gpio-ranges = <&pinctrl_per3 0 0 11>;
+			};
+
+			sys0crg: clock-controller@13000000 {
+				compatible = "starfive,jhb100-sys0crg";
+				reg = <0x0 0x13000000 0x0 0x4000>;
+				clocks = <&osc>, <&pll0>, <&pll1>,
+					 <&sys0pll JHB100_SYS0PLL_PLL2_OUT>;
+				clock-names = "osc", "pll0", "pll1", "pll2";
+				#clock-cells = <1>;
+				#reset-cells = <1>;
+			};
+
+			sys1crg: clock-controller@13004000 {
+				compatible = "starfive,jhb100-sys1crg";
+				reg = <0x0 0x13004000 0x0 0x4000>;
+				clocks = <&osc>, <&pll0>, <&pll1>,
+					 <&sys0pll JHB100_SYS0PLL_PLL2_OUT>,
+					 <&sys0pll JHB100_SYS0PLL_PLL4_OUT>,
+					 <&sys0pll JHB100_SYS0PLL_PLL5_OUT>,
+					 <&sys0crg JHB100_SYS0CLK_NPU_600>;
+				clock-names = "osc", "pll0", "pll1", "pll2",
+					      "pll4", "pll5", "sys1_npu_600";
+				#clock-cells = <1>;
+				#reset-cells = <1>;
+			};
+
+			sys2crg: clock-controller@13008000 {
+				compatible = "starfive,jhb100-sys2crg";
+				reg = <0x0 0x13008000 0x0 0x4000>;
+				clocks = <&osc>, <&pll1>,
+					 <&sys0crg JHB100_SYS0CLK_GPU0_600>,
+					 <&sys0crg JHB100_SYS0CLK_GPU1_600>;
+				clock-names = "osc", "pll1", "sys2_gpu0_600",
+					      "sys2_gpu1_600";
+				#clock-cells = <1>;
+				#reset-cells = <1>;
+			};
+
+			sys0_syscon: syscon@13010000 {
+				compatible = "starfive,jhb100-sys0-syscon", "syscon",
+					     "simple-mfd";
+				reg = <0x0 0x13010000 0x0 0x2000>;
+				#address-cells = <2>;
+				#size-cells = <2>;
+				ranges = <0x0 0x0 0x0 0x13010000 0x0 0x2000>;
+
+				sys0pll: clock-controller {
+					compatible = "starfive,jhb100-sys0-pll";
+					clocks = <&osc>;
+					#clock-cells = <1>;
+				};
+			};
+
+			pinctrl_sys0: pinctrl@13080000 {
+				compatible = "starfive,jhb100-sys0-pinctrl";
+				reg = <0x0 0x13080000 0x0 0x800>;
+				resets = <&sys0crg JHB100_SYS0RST_SYS0_IOMUX_PRESETN>;
+				interrupts = <56>;
+				interrupt-controller;
+				#interrupt-cells = <2>;
+				gpio-controller;
+				#gpio-cells = <2>;
+				gpio-ranges = <&pinctrl_sys0 0 0 4>;
+			};
+
+			pinctrl_sys0h: pinctrl@13080800 {
+				compatible = "starfive,jhb100-sys0h-pinctrl";
+				reg = <0x0 0x13080800 0x0 0x800>;
+				resets = <&sys0crg JHB100_SYS0RST_SYS0H_IOMUX_PRESETN>;
+				interrupts = <57>;
+				interrupt-controller;
+				#interrupt-cells = <2>;
+				gpio-controller;
+				#gpio-cells = <2>;
+				gpio-ranges = <&pinctrl_sys0h 0 0 12>;
+			};
+
+			pinctrl_sys1: pinctrl@13081000 {
+				compatible = "starfive,jhb100-sys1-pinctrl";
+				reg = <0x0 0x13081000 0x0 0x1000>;
+				resets = <&sys1crg JHB100_SYS1RST_SYS1_IOMUX_PRESETN>;
+				interrupts = <58>;
+				interrupt-controller;
+				#interrupt-cells = <2>;
+				gpio-controller;
+				#gpio-cells = <2>;
+				gpio-ranges = <&pinctrl_sys1 0 0 8>;
+			};
+
+			pinctrl_sys2: pinctrl@13082000 {
+				compatible = "starfive,jhb100-sys2-pinctrl";
+				reg = <0x0 0x13082000 0x0 0x1000>;
+				interrupts = <59>;
+				interrupt-controller;
+				#interrupt-cells = <2>;
+				gpio-controller;
+				#gpio-cells = <2>;
+				gpio-ranges = <&pinctrl_sys2 0 0 37>;
+			};
+
+			cpucrg: clock-controller@13214000 {
+				compatible = "starfive,jhb100-cpucrg";
+				reg = <0x0 0x13214000 0x0 0x1000>;
+				clocks = <&pvt_aon>, <&osc>;
+				clock-names = "cpu_sensor", "osc";
+				#clock-cells = <1>;
+				#reset-cells = <1>;
+			};
+
+			intc: interrupt-controller@13220000 {
+				compatible = "starfive,jhb100-intc", "starfive,jh8100-intc";
+				reg = <0x0 0x13220000 0x0 0x80>;
+				interrupts = <1>;
+				interrupt-controller;
+				#interrupt-cells = <1>;
+			};
+		};
+
+	};
+};
-- 
2.43.0

