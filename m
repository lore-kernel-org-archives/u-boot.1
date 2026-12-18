Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6126A606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 09:26:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=GSBhRf4k;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=EN5/8GsS
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1F8F441002;
	Fri, 18 Dec 2026 09:26:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1pBwNFjTf3FL; Fri, 18 Dec 2026 09:26:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1123340D45
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797585962;
	b=CudMQY12UsPVZJAuJOhWDuvNnklvdmpH/rHIZnYLTsGloeFu6TG+9chQBwG9+fr08eM5
	 ftRfJnvIdV/roOzG99Ue/c2VDpoPd+N9qilZjYVSWDjypCbGPPeI8nLRr3r/qsHBmx5Od
	 ntYuVC0lTUX+XUym7nef7xjT5bFmi4vf+GjSUv1KC9Bd/yxwj2D4TGiDemGkAvrku59J7
	 Rth9xLXrIha9F9mQQwYh92F8RhuwTzQDthHIw8xp1LNwFOXBoCtyBMJP9Ur6yrkr9zSP8
	 bH4gfNBRNmzk8dpveCj6oLut0VK+jHiNmUyoqnT8IFWW1oWUpQ8yduWS1XdkdlgrijQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797585962;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:CC:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=YnW0wzb+QFusBJT3orA9VfRDWUONSHvvH0wVqSZdXxI=;
	b=cV2aRQCDXin/iW/J9jO1MSXju4kidXFsr/jn7lqXjoSoT478AuCMv8bpAaaiZDIOZi3+
	 sq6hGAYGtvPP0g2KU+rppeCTaESqTa8LDoisDYJI8/332LZo4Xz/4q34wL/Ct+vql4Fnl
	 hZIh46QvB4cS93k+qh/nhpR38fXUzRM950npx2m1g9E1GBZ5QgsVAGJUobtGh39b3LdqJ
	 ITrSzBdZRI2wYY6/4qlggBsaHzIeD7iQnbl5JHa+qeJL3ZpDwsFZv4t4QOS6s3kQYIsGa
	 VN8JBxVk/EScflRVpGFUUTkyueROD7PkC9TsSy7PnFIvCR+A+ADxTd4hgYfNiycC/uQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b="EN5/8GsS";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797585962;
	bh=YnW0wzb+QFusBJT3orA9VfRDWUONSHvvH0wVqSZdXxI=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=GSBhRf4k670KQj6wrUwPFBBPOcEiD8ljanZq//k8MXW+rm1zfl6wOdSIMmOZg6IGt
	 ov8QzrIruWXUHbiOiy4aDV2RvfjAq1NMsWsC+ScZHMB7UMrsOUCZYG340Me9C3Guv5
	 RtN1Yn52I6fagAXL2l2jFmXL+HYz9NrM4RToE0W9CJuUVbryPNTf7pTUt8rIfzyEDH
	 ZVgtbWpsMc2BU+rllP2JnJM4nWJEhzcl2m7hqtGuof/5F+HZS1/dIb4+xszpcPThoG
	 BYwSZTF9sPjSxU1bLN+I4EOhZ5uswR5cCa4GmR6FpCyc6WykbU2mKbFEtkxnWxY+oy
	 U4vXL8WwO1X4w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1123340D45;
	Fri, 18 Dec 2026 09:26:02 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id CE62D1BF
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:26:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C039640D45
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:26:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QqMDF-1PADzi for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 09:25:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2B63740CD9
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c202::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c202::7;
 helo=gvxpr05cu001.outbound.protection.outlook.com;
 envelope-from=patrick.delaunay@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=EN5/8GsS
Received: from GVXPR05CU001.outbound.protection.outlook.com
 (mail-swedencentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c202::7])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 2B63740CD9
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:25:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YnW0wzb+QFusBJT3orA9VfRDWUONSHvvH0wVqSZdXxI=;
 b=EN5/8GsSSSc280h46y2d5DPMT9+Xn3ctGofZFlkhYVd5P8KQtIwOL0UsSvWHgstqCqFFDZTEgBf1hhCznshAkJrheeAONZ8LUaH6ExbdubUJA9R0IYhlNGUea0KspsEUIs+NDnlq5GXYK6qcPN1oshrypFKBRBV3KG0VMycj5HU9QkylGAM+x0akJ5nPC5PuYzLLiPAZGY06ExQpqxRv80JoV4QMV5fcuWoPFhyYVwP/hwK2rrbXCD/4fQjUpPLiOGbUrG3yUQ6QsYgIthPbQk6B91LkwlawvEFJeBufoX73b0jcCbK7VMyP7j80HscEVFycIOB9BfQuzGaWAbo4oA==
Received: from DB3PR06CA0015.eurprd06.prod.outlook.com (2603:10a6:8:1::37) by
 VI1PR10MB3229.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:803:132::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.5; Fri, 18 Dec
 2026 09:25:53 +0000
Received: from MAD0EPF000008AC.eurprd04.prod.outlook.com
 (2603:10a6:8:1:cafe::9a) by DB3PR06CA0015.outlook.office365.com
 (2603:10a6:8:1::37) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 09:25:52 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 MAD0EPF000008AC.mail.protection.outlook.com (10.167.241.185) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 09:25:52 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 10:26:59 +0100
Received: from [10.48.87.100] (10.48.87.100) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 10:25:34 +0100
Message-ID: <c5a408b8-4bd5-43a5-ac3a-3fc09e13ba34@foss.st.com>
Date: Fri, 18 Dec 2026 10:25:34 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] spi: stm32_qspi: Fix AARCH64 compilation warning
To: Patrice Chotard <patrice.chotard@foss.st.com>,
 <uboot-stm32@st-md-mailman.stormreply.com>, <u-boot@lists.u-boot-project.org>
CC: Tom Rini <trini@konsulko.com>
References: <20261218-upstream_qspi_ospi_fixes-v2-1-acb9205e5545@foss.st.com>
Content-Language: en-US
From: Patrick DELAUNAY <patrick.delaunay@foss.st.com>
In-Reply-To: <20261218-upstream_qspi_ospi_fixes-v2-1-acb9205e5545@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MAD0EPF000008AC:EE_|VI1PR10MB3229:EE_
X-MS-Office365-Filtering-Correlation-Id: 81e4374b-0ad1-4e97-4cad-08df5ce8e911
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|18002099003|22082099003|261102123227099003|10067099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003|261026140227099003|261009223027099003|56012099006|11063799006|13003099007;
X-Microsoft-Antispam-Message-Info: qUxPIXSQ/L4IX2kNZtW/deGNz8MQj5Z8nv8YxxfT13ZxcC+B7W7b/nyrX/CpwNpvGYbbs4N8+nt8Vtq5YeERDaqLUVJd1hzmZbt3bEmvy6tOGq1a6q55pq/4bUi75i9lzpVZm/1/EuAS/cRbw+4wDNrMT6DsPdp8LIXwTYsRYX/8wwghuiebhUXJ1QPHix9tAokHOaJwDETw3PAzq2o/yYlW794ZdlAC6M+0T/9k3Nwn4It9dc35PjHt54sKpSplu1Gm3v4U4nDZzgR8Zoc/Fsy5Jr1iG4pyEr6QWRj89+C2utGb7ssBDJ18JvH5tg55Ls5wnnRHAEp5yGRWGbbyuHeTJnf5cXBBmYGFAxThBlkral+1aV/lzGYny2M/3Ozk20hOGld0ze7phjPbuQkJmKiDxqSuo5cnlrBq2pM8cYxwtOsrTMKoMsdQ+WiFz9s/PW4ZIOJ1EPSZm2UAMjPnLm6Z1GMveuuZNLFK2+Ovh0wCmV5ts3IxcW7K0OOJLmCxvW/9+RnB1z/liuO6uDtY0ImTYvTwcWxG/iLcqIEDf8DynAG5FLmrwUoLuYZM9O0CI+VuggQNXotroddOJ3K0ilixh+9pAuYaeD4mqeZup0kd6gnXrIQ2j9OGC+l1El3uLbFNEEhn6ylT0cFVTikXz86FXXSK4RXmkX0TvaZlJ88=
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(18002099003)(22082099003)(261102123227099003)(10067099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026140227099003)(261009223027099003)(56012099006)(11063799006)(13003099007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: rlDqWoBGMp+er6O5ELSDCQeTOkgMcc6fGYqgd9zz1rEzsejyiDdqt/xKhYemTlJqG+otGSObMWruJovTxChfMLX9oOLArIJV2i7dfCqcxqAHdCAqKAC857ySemn8y5FQYSeWadWv3VJW15HhtqUKy6ykQar0UUFPIr7/KhcnWObN4nfkhHTNhdfdMtyNz4Qbk2G9B9dzOtdhSeRt0hFPlLXfWEDWalC09fDBPq+omNGjQVUMaqWpENi/NR9hnmiVIX8wYdCZWyOxYhR5FDoJcXt3AOILJGk8cARVcV1m3V/lqtAoTd3SnG7pSPzxUQgNIsQNHBa4fbFKNkgGhMQaFiDbRZxa40+RA7j2REimDxlrRBdFE1Idhl7SGCBl1hrcWvSkd7+6ADs6Q3RQlTJ73jL8j2CXuQ1DgJhR3BCbrY3Wy6Im9qi/xAgvd0NDdrWY
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 09:25:52.1223 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 81e4374b-0ad1-4e97-4cad-08df5ce8e911
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MAD0EPF000008AC.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR10MB3229
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 12/18/26 09:45, Patrice Chotard wrote:
> Fix the following warning when building with AARCH64 defconfig :
> 
> ../drivers/spi/stm32_qspi.c:387:22: warning: format ‘%lx’ expects
>  argument of type ‘long unsigned int’, but argument 4 has type
> ‘resource_size_t’ {aka ‘long long unsigned int’} [-Wformat=]
> 
>   387 |    dev_dbg(bus, "regs=<0x%p> mapped=<0x%p> mapped_size=<0x%lx>\n",
>       |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>   388 |            priv->regs, priv->mm_base, priv->mm_size);
>       |                                       ~~~~~~~~~~~~~
>       |                                           |
>       |                                           resource_size_t
>                                           {aka long long unsigned int}
> 
> Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
> ---
> Changes in v2:
> - Make usage of type specifier %pa.
> - Link to v1: https://patch.msgid.link/20261217-upstream_qspi_ospi_fixes-v1-1-12c91093ebac@foss.st.com
> 
> To: uboot-stm32@st-md-mailman.stormreply.com
> To: u-boot@lists.u-boot-project.org
> Cc: Patrick Delaunay <patrick.delaunay@foss.st.com>
> Cc: Patrice Chotard <patrice.chotard@foss.st.com>
> Cc: Tom Rini <trini@konsulko.com>
> ---
>  drivers/spi/stm32_qspi.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 

[...]



Reviewed-by: Patrick Delaunay <patrick.delaunay@foss.st.com>

Thanks
Patrick

