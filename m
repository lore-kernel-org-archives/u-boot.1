Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 412D1606A324
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 18:21:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=OWVIRvay;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=mYZQdUWH
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0E1E680CE0;
	Mon, 14 Dec 2026 18:21:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7H9WaY-J2BDs; Mon, 14 Dec 2026 18:21:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6334D80CE9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797272516;
	b=b1RGycZJ+2T2Xqr0CEfLaTo/gm1CT9gbYvH6R5G7s+1eai28tyNQ1k1FW5FOxcadaSfr
	 DnmYW8eu4cUJyFRJzSd8ePnOpjTPiAX7BKykg7FGgLSs1xj4LfdzmunypgcrpOfb9bOjH
	 8vVuXDVyiEqREk7ESuCAqTcd0/BToNi2Ori7ciz1hY4rOFCbe2Ij4uZ6L8d4Fv5eGQP30
	 GIoM7s6DbUzBsbSqWQF38Dx5TRNkH0hjYdGOxzyeop0kpxIALa4poa+puBRFJlntYeV40
	 gXb8zj6TbRyN2lJxaO0wkFgQZtslLv/68vpH8syEQl0VYM6FRABPTinSq1W2VHjc0ag==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797272516;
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
	bh=WxdHSifY/JmT+ztEZc67kwdYcb2IoYOtb9or/qYykX8=;
	b=j4woMe1eIdkxIupO2+FEioyolgNelYqnF+HcYP1yR3wENAF4EI5l5KATajkUFZyRSUOb
	 DozjtHUaReeHjOU0kJFP7y3MG2jXwXeSEmr79ons7zoSt03aMGbh8WXN0aIVuAltK1rbX
	 LON8hw3OiV9GKO1gvIW94WJUpV+nfptCHIQTSSGDr5cmpsaj7+OwG6C5Bk4/DYK4bLgiD
	 yD6udUjM4mk2m6Hv8th/v0dGS0ezqPoAylOPvGm1Oi0xHu3WjiNoHUpjiq0S83olNHoOe
	 3ymkhX2IP4taXdCmJN2XaS7jGWBjcYYHBNbB16YUMmHSSJFawyU3zNDIjs1nm84cOyw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=mYZQdUWH;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797272516;
	bh=WxdHSifY/JmT+ztEZc67kwdYcb2IoYOtb9or/qYykX8=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=OWVIRvayitJJeO/WcOWV5edQ5wmZczbykX9GOaZmmufyDdEUx1xLN28tj7PZdpNMd
	 19G3N2NbeBB32TUNouVDQ3dCcPjWg8EdYCM3vAhbJpeS32dZH/9ny+wFeWfB3MyB1x
	 6Sff44iRwvnMjrUiNy7AV5znrLen2XZfg0cwceCcdoTgloSiGUFzrI+HuC0bDb3NkZ
	 /aO7eVSwb9V4xhUPaoHfR/H1qaU8HcyDZ/kp0ee/T9gjVehZOs2BRfqAM8VXY4RUzW
	 AapJMvbnwErVe+J4ao8NllTCz1ujbQmn+p0NiLXlukm2KqL1eFAkgnv32Lsvv4OPP0
	 bFqRY53r4NtHw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6334D80CE9;
	Mon, 14 Dec 2026 18:21:56 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 9058AD7
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 18:21:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7BA1180CE9
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 18:21:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2flOIM_GQZVf for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 18:21:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9EFC580CE0
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20a::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20a::7;
 helo=pa4pr04cu001.outbound.protection.outlook.com;
 envelope-from=patrick.delaunay@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=mYZQdUWH
Received: from PA4PR04CU001.outbound.protection.outlook.com
 (mail-francecentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20a::7])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9EFC580CE0
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 18:21:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WxdHSifY/JmT+ztEZc67kwdYcb2IoYOtb9or/qYykX8=;
 b=mYZQdUWH5yMu06Lrf7yeL8iYm/uisiNMt1Zjlzp/z499/olsjwgUyeGzc5IQQ7Hb8kn2B/af8/DS90ZxRMbatK7v910FmOd51EAMDKmQRJFETVm4OJlLzXWVyQCXNHWUE4XrBCX5ANGgKQvjbG13eWqcwR/OU8g45LS0Y2QM85UtC8QwIRNgShu0viLgUNJB1BTx6FEbs1Y4cE8Tq78hVu/G6rMPxy1Qbo3b8NhQHpp7cPelUkEezmRK17/QgrsFr1s09svyGABt4RnI2ymC5jseWh5lAL660XFu3JBtjnNOsLSkB7UZKRmdHoLqO1t1E0wUwGXWcswtc++TADSPYg==
Received: from DU2PR04CA0183.eurprd04.prod.outlook.com (2603:10a6:10:28d::8)
 by PAWPR10MB7650.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:35f::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.6; Mon, 14 Dec
 2026 18:21:47 +0000
Received: from DU2PEPF00028D06.eurprd03.prod.outlook.com
 (2603:10a6:10:28d:cafe::b) by DU2PR04CA0183.outlook.office365.com
 (2603:10a6:10:28d::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Mon, 14
 Dec 2026 18:21:47 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DU2PEPF00028D06.mail.protection.outlook.com (10.167.242.166) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 14 Dec 2026 18:21:46 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 19:23:19 +0100
Received: from [10.48.87.100] (10.48.87.100) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 19:21:45 +0100
Message-ID: <2f207967-a2df-4200-9d47-0ecb3c94b55e@foss.st.com>
Date: Mon, 14 Dec 2026 19:21:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/3] clk: stm32mp25: remove PCIE bus clock from the clock
 configuration
To: Patrice Chotard <patrice.chotard@foss.st.com>,
 <uboot-stm32@st-md-mailman.stormreply.com>, <u-boot@lists.u-boot-project.org>
CC: Lukasz Majewski <lukma@nabladev.com>, Tom Rini <trini@konsulko.com>,
 Gatien Chevallier <gatien.chevallier@foss.st.com>
References: <20261201-upstream_clock_update-v1-0-a81cd2bfbb77@foss.st.com>
 <20261201-upstream_clock_update-v1-1-a81cd2bfbb77@foss.st.com>
Content-Language: en-US
From: Patrick DELAUNAY <patrick.delaunay@foss.st.com>
In-Reply-To: <20261201-upstream_clock_update-v1-1-a81cd2bfbb77@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DU2PEPF00028D06:EE_|PAWPR10MB7650:EE_
X-MS-Office365-Filtering-Correlation-Id: 393446f4-5ffb-40c7-6932-08df5a0f1d2a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|22082099003|18002099003|10067099003|261026121527099003|261026140227099003|261022105027099003|261021121427099003|261021123027099003|261028144727099003|261022075727099003|261102130727099003|261102123227099003|261009223027099003|6133799003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: Z0Wxiy+2IW7NNF5KtNKCXX3m9GRYLQvgpsX60IU3z4nrVKB0tq+w2HnSpQn8N1k/gXm0Ul1TKbLfJzIUEhEG/YTxnCMuQ/ZBd0XQgGujaNcouO9nsqOdV2X3lt3G2sywuB8pMD6W15d0uXwpITRUZpNrBR5VH9hoLdB8dhz8fAhGR1sB0U+fvlpMfaoyNoJJzIuex0Tbi66JWItOdwkGCiRIWHZAo+Uh+zvTia0VnEFN2851e82ewNkqdnD40ugLXjf29PkFdwFTzplR6PXd/zyDZUeF0wJ83wDFiwRBWMwbc00SyPnXAx/e3MFFzz3I9elPL2BVteqt8rVC+xNHWMSFq1nXxH4xAQOHb2UtIy8L+RCC/LfTZy3bOozbv0tGNEWwQxkaE+qzuXR1N1ARt2FfxMtwiKVgaZhx6m5FgMkPCzamNce9jre33Dxhls/zXimOv2EHBTdbb+23tX4d4k71P9QHlDEFdgThwndDQzJkjyTqzIaFaK2oRAlqM41MyimbkvJCJ9iKLX3M2RZzLoWxgMX5NgJmNhemzpnH6XXTaVu4RV0t9WHovyidLxvJ9gjSyIg/OZI0ZwlUN49aY0YLM7Ul8ji3f3gImSJxSYAVkiYOw6yL8vJOayrSTN8nTo7QLH+UbYkti3uqIapQXOB6DT1UfujGuPGY7v7eCLE70hlW/8P13RywlAfn5on06pXoBKAMOBphHb3y634xtg==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(261026121527099003)(261026140227099003)(261022105027099003)(261021121427099003)(261021123027099003)(261028144727099003)(261022075727099003)(261102130727099003)(261102123227099003)(261009223027099003)(6133799003)(56012099006)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: DQAVwuPKnP9qFeqBT2rM/9DnnIQckAeR5u+etQTlixOVfy8Db7J1H2+RHj5nRQknmBSx+NKqFz0FD9qGuViU97v8LnDyAA4k5GD14MsfSsPefrhogJmrN4HVhQvxnBpfLzNudsnzDbxozQtsZn29wIJdGHeJ6gMWvLZTUwDZTokRbBZ9ywNww+79cGqVWEbUCik3wv0LcIKghnOUNNbSLa656K3nCeGSmp1j2B8IMqe/BDv9AhJjlEb7lhkcvPn3J7FSS0oSmPfD8ftBwCZFMgPHFqqqcAdgJ+MJXfvekEt9WFZfwAmT1IJQvTxkY8VjsXc5JEaiAD40GBrd0593G4T//udpDSaSc930XbH1GE3XXNRbLuz7lUqjwAJRfibvMKlUKXuA9cv/mEj8beUT2LkLOPtHEYwmbwHqe1Fe1lo6RcPy4GhQJtjdN37miTbj
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 18:21:46.9050 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 393446f4-5ffb-40c7-6932-08df5a0f1d2a
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DU2PEPF00028D06.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR10MB7650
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

Hi,

On 12/1/26 15:49, Patrice Chotard wrote:
> From: Gatien Chevallier <gatien.chevallier@foss.st.com>
> 
> PCIE bus clock is now managed by SCMI, remove the clock from the clock
> configuration.
> 

As clock is shared between PCIE device and associated RISAF, clock are shared between
OP-TEE and Linux. This clock will be exported by SCMI in next Linux/OP-TEE releases.

Even it is not yet done.

"ck_icn_p_pcie" can be removed in U-Boot clock driver without risk and without waiting
as CK_BUS_PCIE is is not yet used and U-Boot don't have a PCIE driver.


> Signed-off-by: Gatien Chevallier <gatien.chevallier@foss.st.com>
> ---
>  drivers/clk/stm32/clk-stm32mp25.c | 3 ---
>  1 file changed, 3 deletions(-)
> 
> diff --git a/drivers/clk/stm32/clk-stm32mp25.c b/drivers/clk/stm32/clk-stm32mp25.c
> index 93ee38ed59e..720ec214f25 100644
> --- a/drivers/clk/stm32/clk-stm32mp25.c
> +++ b/drivers/clk/stm32/clk-stm32mp25.c
> @@ -700,9 +700,6 @@ static const struct clock_config stm32mp25_clock_cfg[] = {
>  	STM32_GATE(CK_BUS_OSPIIOM, "ck_icn_p_ospiiom", IDX_ICN_LS_MCU, 0, GATE_OSPIIOM,
>  		   SEC_RIFSC(111)),
>  
> -	/* PCIE */
> -	STM32_GATE(CK_BUS_PCIE, "ck_icn_p_pcie", IDX_ICN_LS_MCU, 0, GATE_PCIE, SEC_RIFSC(68)),
> -
>  	/* PKA */
>  	STM32_GATE(CK_BUS_PKA, "ck_icn_p_pka", IDX_ICN_LS_MCU, 0, GATE_PKA, SEC_RIFSC(93)),
>  
> 


Reviewed-by: Patrick Delaunay <patrick.delaunay@foss.st.com>

Thanks
Patrick



