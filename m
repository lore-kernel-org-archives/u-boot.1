Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 583E5606A326
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 09:53:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=gzaf7bCX;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=XbobDojD
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 16EE280EAD;
	Mon,  7 Dec 2026 09:53:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id p3cNcHpD8SQD; Mon,  7 Dec 2026 09:53:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1E75080DFA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796637209;
	b=Pw5gZUT60XgV1NxE95zB5ojRTXfFXquFZgbeq2hd3kjxW2OkKyDZCBQWk+9XrXXIVNIt
	 PYQh8ob3AEA20cDgQ+5mI14Re4Dh8ltTCOS8JTzl//Kot+X73ancn2lg2li+SBcwKAu5L
	 v6VYp8q6BRtEekMS1E+HCz+OiFy69sNNWclDKmxczAdH6ZpfsFUY17GeyW4MABvIM/1fX
	 uAPhxhc+z+C/PX8CNsndGpN0pQwFwSrxS4C7Wr2WhTWaO3dEv4odadYoScyfbbRmsXaBo
	 06Nb8T93rv1wL1inRb3GzjAHCFR6P3cSJ4wNpE/4Qo2JaW5faRgDwaRDCHryn0MqLhA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796637209;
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
	bh=TWAWonk4Xmpe1+yrDYXRFHfID1UmBqOy2gUW5AIZJwA=;
	b=RKzHULR+qyWB1oxC2stV+PK2R4PjBcG7JLILnkj3NjKyAIDRirIQQRxRi87zmXXgKXJi
	 DUXHAtnHYHz+TFISoroysMZR+GGAcGyKhHV3lvetTxtX9IGo14Y7ec3zpw00PyhcPqIl5
	 uPBkpP3vu4LmkYvc9xUbB+YdLq8yGx6ae190fcLds5jIX4ZiiOs2/pR+p6QCMaB7AiHtF
	 D3sRggK7rE9nsE3uYwqO4Gim0ySZ5VwRBn7uTulsqFuLHdz4/C9cKAmw86PkTcKQSWfhm
	 znApuzRQdRohT+uSJwbCMvvs31erD+Uve5Fo39xY0D9QkweM/ukDryM+2IuxXclcxow==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796637209;
	bh=TWAWonk4Xmpe1+yrDYXRFHfID1UmBqOy2gUW5AIZJwA=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gzaf7bCX5/CoXE+zz4ElPYgvaCvg84t9i0MalQWDRlLeUXW7XKVTrAR9/wqDNAukW
	 qeEANV+SWwOtrnZ5ahYyx4uEpvMXThcUFcTtaWStQlXyy6oGvO3XdKzitdiwgL0fUO
	 bsy3GHTMpV6VzxPv9s3Zj3X88fiavwpRdhBfmr5sPmMvJKeDJDzMFJrHlvg6hr3QLK
	 gRMSOwTci3+u9gAdzECYRo3RcDLQ1CC1mp9WXY8UnUf8cwOPpkdnJRcDgxUIYLfZYp
	 qDuryQViuCYuYc4EKqzArp85VHXACwEvRlzc9khdPng5dN227GIZdOmetk53XL0mm2
	 xRGtzYchQbu9w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1E75080DFA;
	Mon,  7 Dec 2026 09:53:29 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 73D4E36A
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 09:53:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 65F814068E
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 09:53:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4nE8xVgWhz4W for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 09:53:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CF7A54068C
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::3;
 helo=as8pr04cu009.outbound.protection.outlook.com;
 envelope-from=yannick.fertre@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=XbobDojD
Received: from AS8PR04CU009.outbound.protection.outlook.com
 (mail-westeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::3])
 by smtp4.osuosl.org (Postfix) with ESMTPS id CF7A54068C
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 09:53:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TWAWonk4Xmpe1+yrDYXRFHfID1UmBqOy2gUW5AIZJwA=;
 b=XbobDojD2s/pT80Pq/nXCJgrZzrmn82KL/2GLCxAn0NUOCA0JWdeUe3cE25GzcOeLi/pZ45IaSEPX12DsvERpSHm2TQ7++z56PwVlDhE7tnNd1JWxmzEWH/xSw3LZLzKnRVZHH6GCNMTL/uMMOwRBA/g63PPysTnn8ADW/kTC67EDb1UpS3CWhI+vgRnBFyAJgpcg5q2tMNfgU9zUqkVgfh9slWcvTg99047l02CRKsNoOMOE9/otCNxQIcxHJCU6ct0zv3Oxr763LJ+YuM7LMBBs6D/jKKWrd/oovBTe1uLS36QbV+KLvl4Rm+A6nFRQteX+73RIvhSLs5ZaClIbw==
Received: from MM0P280CA0009.SWEP280.PROD.OUTLOOK.COM (2603:10a6:190:a::24) by
 BR0PR10MB873942.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:2c8:38::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 7 Dec 2026
 09:53:19 +0000
Received: from CPH1EPF0000051D.eurprd04.prod.outlook.com
 (2603:10a6:190:a:cafe::7f) by MM0P280CA0009.outlook.office365.com
 (2603:10a6:190:a::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 09:53:19 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 CPH1EPF0000051D.mail.protection.outlook.com (10.167.241.232) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 09:53:19 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 10:54:40 +0100
Received: from [10.48.87.178] (10.48.87.178) by STKDAG1NODE1.st.com
 (10.75.128.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 10:53:18 +0100
Message-ID: <801b421f-2715-4eed-8da3-e8b0a628155c@foss.st.com>
Date: Mon, 7 Dec 2026 10:53:17 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 23/29] video: stm32: ltdc: select the pixel clock
 source on STM32MP25
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>, Patrice Chotard
 <patrice.chotard@foss.st.com>, Patrick Delaunay
 <patrick.delaunay@foss.st.com>
CC: <michael@amarulasolutions.com>, <linux-amarula@amarulasolutions.com>,
 Anatolij Gustschin <ag.dev.uboot@gmail.com>, Tom Rini <trini@konsulko.com>,
 <u-boot@lists.u-boot-project.org>
References: <20261203171852.62649-1-dario.binacchi@amarulasolutions.com>
 <20261203171852.62649-24-dario.binacchi@amarulasolutions.com>
Content-Language: en-US
From: Yannick FERTRE <yannick.fertre@foss.st.com>
In-Reply-To: <20261203171852.62649-24-dario.binacchi@amarulasolutions.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CPH1EPF0000051D:EE_|BR0PR10MB873942:EE_
X-MS-Office365-Filtering-Correlation-Id: c02df884-7719-41bd-b091-08df5447ec29
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|376014|1800799024|23010399003|82310400026|22082099003|18002099003|10067099003|56012099006|261021121427099003|261021135927099003|261102123227099003|261009223027099003|4143699003|11063799006|5023799004;
X-Microsoft-Antispam-Message-Info: SB5HsQoA5zgzW3LZs9jTThS6CqfOzFdo8Js0QtChTdOzAUM3z3APaxU8w6opShZd24ELn6w/DVb6niAtr3bfY6YQj5LuypBVK2nRyHkmD5WwCVZ1hGelOt3wfvpXm36PlBsAjpseLZjRqKWm1D7nh+yYgWiVtOY6Zs5EL426yykrs6C2DTJ7QRLYyQsXxljGQ+sCQcdfYNVD/NOE04qX2iseMpbM0jSDQi6hKQ3OuGMCUtKSQ8htH1V9DOw5blxkldfBd5mk+XjfHtY1eDMkhmftl2joDtWMqRF/jRr0tPz3G1lA7k2UEZFUC/TpDgQ/RoLwfRkUX8ZQI355xiplS856R05nmKZ/0OQzoHVjlbzdtEtS915v0AdLvBy7CR8zNc0pUw0UIY5YUB0l5NOL1rtqXPiBfLzkww7PJVrKfhxBYdeLUu4BtWei/PyrEgTpDAaKzJQMWYM2vKeWVTt5qAx1zP3bCa9jqiJRS3ohXXfk22Ix8kSvRiOHaVdJbgrOPYBV9VyCFt4/bS1SS50muEhVZZL+/c8Yc4eAKbCqJ1VmXMa+7y4Wbf6+FoSEuZ6qxE1jfyLFSY/jiYGuMO+I3hRh3GWxyhrkyZVezw6HkWK8S4eegmu/DMtKcT41cbNGtMQ65PQPgNxqoZTtwUOQd4Ybp/u5l3YdrLAMicOhPraRLvbsZO46p7mkmDWGDd7tEurXvd1fHPCBCfJDiLABLA==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(376014)(1800799024)(23010399003)(82310400026)(22082099003)(18002099003)(10067099003)(56012099006)(261021121427099003)(261021135927099003)(261102123227099003)(261009223027099003)(4143699003)(11063799006)(5023799004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: DVAgPImLDMw219yyuGZ2wvpdnpf0ghGZQ/2KltQW9bnNZ3CBQnvwpowAiC0y4U7yL2MUFk9iaoapTlTkhjg1tUotgKyKUOJX1YJTrNOjZYlddWAKSTlbLULVXu26dWa8GzeKcPzxvcE70HQdaVzaRFgQmQ7XdWbehzsdU0brYCpRmvjsa1jTaYwJGVZNNlzx7smQjj9HK64/O5W2f8gMWBjSYGv11MMCuerX3T3ypEvGCPNHcSJvhAgkjglxVNxp7XAbpmUIbvdpRPnUXqClnH0YPdxng5430jtSmNVgOP6/OVt4CgDov5PDZfrsnfgJ+k6uCPoiY5pka4tWIMVHcBgLXjaUz50+hHAroxSP0OT5WC6K3kZoZVacZpICaui0uEybs/axRxPZIymGA8Jbgzfb0gB223h5OvF6HTyiDSgMRNSnmIbc+AQLU3tEb5+P
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 09:53:19.0419 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c02df884-7719-41bd-b091-08df5447ec29
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: CPH1EPF0000051D.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BR0PR10MB873942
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Dario,

thanks for the patch.

Acked-by: Yannick Fertre <yannick.fertre@foss.st.com>
Tested-by: Yannick Fertre <yannick.fertre@foss.st.com>

Best regards

  On 12/3/26 18:18, Dario Binacchi wrote:

> On STM32MP25 the LTDC pixel clock is selected by the SYSCFG DISPLAYCLKCR
> mux, referenced by the "ref" clock of the LTDC, whose reset value is the
> LVDS PHY clock. As nothing programs it, a panel connected directly to
> the LTDC gets no pixel clock.
>
> Select the LVDS PHY clock when the LTDC feeds the LVDS bridge, and the
> LTDC kernel clock otherwise.
>
> Co-developed-by: Yannick Fertre <yannick.fertre@foss.st.com>
> Signed-off-by: Yannick Fertre <yannick.fertre@foss.st.com>
> Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
> ---
>
> Changes in v4:
> - Select the LTDC kernel clock by default, as it is also needed by
>    the DSI bridge
> - Add Co-developed-by tag
>
> Changes in v3:
> - Select the pixel clock source only on st,stm32mp255-ltdc
>
>   drivers/video/stm32/stm32_ltdc.c | 52 ++++++++++++++++++++++++++++++++
>   1 file changed, 52 insertions(+)
>
> diff --git a/drivers/video/stm32/stm32_ltdc.c b/drivers/video/stm32/stm32_ltdc.c
> index da580a78a5db..0351cd98bc4d 100644
> --- a/drivers/video/stm32/stm32_ltdc.c
> +++ b/drivers/video/stm32/stm32_ltdc.c
> @@ -12,7 +12,9 @@
>   #include <dm.h>
>   #include <log.h>
>   #include <panel.h>
> +#include <regmap.h>
>   #include <reset.h>
> +#include <syscon.h>
>   #include <video.h>
>   #include <video_bridge.h>
>   #include <asm/io.h>
> @@ -275,6 +277,12 @@ static const u32 layer_regs_a2[] = {
>   #define HWVER_40100 0x040100
>   #define HWVER_40101 0x040101
>   
> +/* STM32MP25 SYSCFG pixel clock mux, described by the "ref" clock */
> +#define SYSCFG_DISPLAYCLKCR		0x5000
> +#define DISPLAYCLKCR_DPIVSLVDS		GENMASK(1, 0)
> +#define DISPLAYCLKCR_LVDS		1
> +#define DISPLAYCLKCR_DPI		2
> +
>   enum stm32_ltdc_pix_fmt {
>   	PF_ARGB8888 = 0,	/* ARGB [32 bits] */
>   	PF_ABGR8888,		/* ABGR [32 bits] */
> @@ -709,6 +717,41 @@ static int stm32_ltdc_of_to_plat(struct udevice *dev)
>   	return ret;
>   }
>   
> +/*
> + * On STM32MP25 the LTDC pixel clock is selected in SYSCFG_DISPLAYCLKCR
> + * among the DSI byte lane clock, the LVDS PHY pixel clock (reset value)
> + * and the LTDC kernel clock. Select the LVDS PHY pixel clock when the
> + * LTDC feeds the LVDS bridge, the LTDC kernel clock otherwise.
> + */
> +static int stm32_ltdc_set_pixel_clock_source(struct udevice *dev)
> +{
> +	struct stm32_ltdc_plat *plat = dev_get_plat(dev);
> +	struct ofnode_phandle_args args;
> +	struct regmap *regmap;
> +	u32 src = DISPLAYCLKCR_DPI;
> +	int index, ret;
> +
> +	index = dev_read_stringlist_search(dev, "clock-names", "ref");
> +	if (index < 0)
> +		return 0;
> +
> +	if (plat->bridge &&
> +	    device_is_compatible(plat->bridge, "st,stm32mp25-lvds"))
> +		src = DISPLAYCLKCR_LVDS;
> +
> +	ret = dev_read_phandle_with_args(dev, "clocks", "#clock-cells", 0,
> +					 index, &args);
> +	if (ret)
> +		return ret;
> +
> +	regmap = syscon_node_to_regmap(args.node);
> +	if (IS_ERR(regmap))
> +		return PTR_ERR(regmap);
> +
> +	return regmap_update_bits(regmap, SYSCFG_DISPLAYCLKCR,
> +				  DISPLAYCLKCR_DPIVSLVDS, src);
> +}
> +
>   static int stm32_ltdc_probe(struct udevice *dev)
>   {
>   	struct video_uc_plat *uc_plat = dev_get_uclass_plat(dev);
> @@ -719,6 +762,15 @@ static int stm32_ltdc_probe(struct udevice *dev)
>   	ulong rate;
>   	int ret;
>   
> +	if (device_is_compatible(dev, "st,stm32mp255-ltdc")) {
> +		ret = stm32_ltdc_set_pixel_clock_source(dev);
> +		if (ret) {
> +			dev_err(dev, "pixel clock source selection error %d\n",
> +				ret);
> +			return ret;
> +		}
> +	}
> +
>   	ret = clk_enable(&plat->bclk);
>   	if (ret) {
>   		dev_err(dev, "bus clock enable error %d\n", ret);
