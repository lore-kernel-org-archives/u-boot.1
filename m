Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4B3A606A322
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 20:35:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=1DQG2Cr2;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=CvvrvyNP
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8FBDC6FBD5;
	Wed,  2 Dec 2026 20:35:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uAYzlrOeEpCd; Wed,  2 Dec 2026 20:35:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A39036FBD9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796243749;
	b=MVoClMHCEjeC8RA/h/6yukb7HBEZp4d1DLP5BN1tnoim01LoAa61mqoa04k6PxhxuWgI
	 ZPGmsEIYiibkp7YCO1aFWrR3SQM60PcXwYPByMFXzkA+wJw3JWrWLP4XDZCgtkeIIC5t8
	 Oqw1kqiGx+5HyjGGRsesbCYgR9r0qb1YlDZLWSnmag20u4TTdkJgzC59aAx9pQKLUAm5L
	 lZqufiZr4TYVt/oEQYrlaL0dKXi5wQCSn92ci+JDZrhvyRXCe78N8ylcJ7rYK1ql2q1R2
	 WppTKXBt5ZtDhd70hcDL9ZmJUA+FSdc9H5F1I76q4y/0OklhK6MrFiXdI+UNHmpFpkw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796243749;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:Received:Content-Type:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:CC:References:Content-Language:
	 From:In-Reply-To:X-Originating-IP:X-ClientProxiedBy:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=03iBOgIrS3AJwoOn3mkmzWOa7fPoDvn7ZPtwSraizRA=;
	b=OKr3I2KjwLjX5PLlDRADVGI10crejQ1UcGKNDKXg7ElqruxUYWR1Qe+q3fwb/HjKjkgb
	 hq0/DtkDobtLSjmPTHSkmj7vuJz9S5yLdTq4j45NIaaFawtgtkf/HKVj7hQ+BvuvcAfo3
	 S1R/+/nA7NhKTk30jX96rzTpi1Lrzkw2RbFbyuj3/+xaa+N1qQAJ4BJ7FlMQkIzMNMuYV
	 Tr6uztX8YDg85Wtnx28koDPBXlbJQYsC/GFsw8Gqa/ktgthW4+9WawyBhIPKMlrl1cNtb
	 JfbReVLq0nuEDV3AJ+NszF/vLk+PK7m5qQKHvzR2jj9wZl6p5ta28bxKHHr5g7lKBAw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=CvvrvyNP;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796243749;
	bh=03iBOgIrS3AJwoOn3mkmzWOa7fPoDvn7ZPtwSraizRA=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=1DQG2Cr2pWWHSO4IHhoeijAEVpSR+fX3KbtjpSsb+maiZYNOlQNWCkiq8S01ZRpfK
	 9y9vokt/l3F3cvtcZ1Xlg8vd3yNE9ktGFVPteBbRisWo27QrxLg9EY0FGsHMzDTrf7
	 1cq/F7jcjRoECRL37AwnBzkx3pGKKAyITXt07LuGajn2ZHkLoFTM0GrfSlkXLauwDC
	 5qMDqgjQ1GJkgwD6FUJRlf6anErJ95Jaw8Pf7L2reALqJr3G+D/DdMuu1G5WFkuRA9
	 EIWb9jspR12jPbzy1deWGb0REfonVFD+0fijgtHSI5Jt6ZEi83kFswjeiSxvibiMET
	 O98/FwCz6gEMg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A39036FBD9;
	Wed,  2 Dec 2026 20:35:49 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id D20602B0
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 20:35:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id CF10A6FBD9
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 20:35:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id A6yTcYSycdxd for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 20:35:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 38ABD6FBD5
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::3;
 helo=as8pr04cu009.outbound.protection.outlook.com;
 envelope-from=yannick.fertre@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=CvvrvyNP
Received: from AS8PR04CU009.outbound.protection.outlook.com
 (mail-westeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::3])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 38ABD6FBD5
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 20:35:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=03iBOgIrS3AJwoOn3mkmzWOa7fPoDvn7ZPtwSraizRA=;
 b=CvvrvyNPUElTvHZnkelLTpNMTU5YQZPzMM01/Q7FoyEiFJwJ1BMW0uIe1S3qmqghyOvbJTty6lOzovuZPILXyeKwXjSfZqrI0GsGoacgp+9NXazs7fBTuOV9vxmF7df7JcRoIW6qv9M9vPoIynFI6NY/9xpMop3hxacJUyUPQbNAtsOIlALX2fv66J8q6PNAGSrRd9+3q6sLviiow3WC+j6OsFqYuYsJjSpwqmx6nWmS650DPFoHoKW0wEPWu55qnHHcqdmcGFfW4588EgyuIOeiUpxlwvjc5RBULrsvUOT1sgx6BSRpOTShzWq+V7wTHYdWu8pfMTyNG7g5UW/2eA==
Received: from AS4P189CA0054.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:659::18)
 by DB4PR10MB6069.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:38f::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 20:35:39 +0000
Received: from AMS0EPF00000566.eurprd02.prod.outlook.com
 (2603:10a6:20b:659:cafe::76) by AS4P189CA0054.outlook.office365.com
 (2603:10a6:20b:659::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.11 via Frontend Transport; Wed, 2
 Dec 2026 20:35:39 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 AMS0EPF00000566.mail.protection.outlook.com (10.167.242.116) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 20:35:38 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 2 Dec
 2026 21:36:37 +0100
Received: from [10.252.18.166] (10.252.18.166) by STKDAG1NODE1.st.com
 (10.75.128.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 2 Dec
 2026 21:35:30 +0100
Content-Type: multipart/alternative;
 boundary="------------ZojsanftyAKkuqhcR0g0Swd5"
Message-ID: <ab152bcb-19b5-41c5-95f9-d2dd0980a92a@foss.st.com>
Date: Wed, 2 Dec 2026 21:35:29 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 23/29] video: stm32: ltdc: select the pixel clock
 source on STM32MP25
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>, Patrice Chotard
 <patrice.chotard@foss.st.com>, Patrick Delaunay
 <patrick.delaunay@foss.st.com>
CC: <linux-amarula@amarulasolutions.com>, <michael@amarulasolutions.com>,
 Anatolij Gustschin <ag.dev.uboot@gmail.com>, Tom Rini <trini@konsulko.com>,
 <u-boot@lists.u-boot-project.org>
References: <20261128131125.2141352-1-dario.binacchi@amarulasolutions.com>
 <20261128131125.2141352-24-dario.binacchi@amarulasolutions.com>
Content-Language: en-US
From: Yannick FERTRE <yannick.fertre@foss.st.com>
In-Reply-To: <20261128131125.2141352-24-dario.binacchi@amarulasolutions.com>
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AMS0EPF00000566:EE_|DB4PR10MB6069:EE_
X-MS-Office365-Filtering-Correlation-Id: 9362c93f-471f-4e0e-063f-08df50b3d37a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|36860700016|82310400026|376014|10067099003|261102123227099003|261028144727099003|56012099006|261022105027099003|261021121427099003|261026140227099003|261009223027099003|18002099003|22082099003|11063799006|4143699003|5023799004|8096899003;
X-Microsoft-Antispam-Message-Info: 4FFU7H5s3KrLUvPq57FNfXRaQ+zFN/gvJOuEv9gtYzXAcN3A/pjag9/+b7Q4AWkzfaiDIC6xyMcsvV9CpuddOWJCzQIrJMbXXi1B0Som/37SCFS+z/KvibbSodtAFbEq03pOWPexU8mm0lLWm3n1C1KBGCoHapGQpdxD0tne0u0u7YG1lESe+CNi8MWiztDZtHp1Ub28wlj7Van6kA8Lb8ZHtSFSDSGMK690kQSpyGkdP8p/OCUUpLFvbgQ+HpzHbGF95rsHcf8vMOdSjka1/7oO9hkS5nBGKUSrzxpk18d1pVKu3nstFLNeJCfz5rgUycHB9a5f4YpnfxqZxunaL31RmHKqxWNwA169eIsCYCDTuFkf2pu7Hd8qnDamNepBfureSCOSVPv5svdewWKiaN++A19dbvxq2+qGi5KMfvWC32bA02UKpKTwy+PFYh2eJI1PE5roHfvRdaAXVyLVBnBy54BQQDpbGV5GQeEMbIyvBJHZy1vaUXrWRi6fX9MkKTfAkpZE8caL4zo2I0WU8inwsrcvb6UjrSkCMQCRkaWNaE+JRz9RDZf8eQUDSBq2gKjNYeKeaxGXFxFZLRFRCOZbFbQP3pYEVZjg2pWjVAW+CGYapP9HdScBttHnUt7Xdq1vMQPw6G1+QzOHFMPYAPWm7IFueRHWR0e6aQ9JiWwse5MoGmtlCC63nsV6qUpQK2VnZc9YUy1vRWtiekPUrw==
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(36860700016)(82310400026)(376014)(10067099003)(261102123227099003)(261028144727099003)(56012099006)(261022105027099003)(261021121427099003)(261026140227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(4143699003)(5023799004)(8096899003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: UacCigdyLQqZXmqgWHJXLb3/8HlukCJ2dF9O2iTuHUIHDjyyXsnnpJfPQLYIia1ZB/jkRup9iHp6d69PfbGRSUo18BP21+315L3C2b5WNGmUyT9gHQqhsPVigYjDyxGNuGl12ekmEp8f1HBx4/+mfCoPFnkKeRWrlv+8qCv2ooUn3+1XylA1hc1Cjj4g6HFS6mwj7nZ1+4iQOUekIQXETdNvjjfqo9CvIZZUjPvQOUm5dsrLnzkKyL4N4xL49DxAigssXbhfymkGtdM5GrVIb2EdfAW3BPl9CuS6d46FT5W7j7vNOXEJZIuNHYwei+u89mcsoBAOBPCBtcSMRxQdahUVKnQH85xg6zxoQcCS0bz+vDzb59gokzfi/6ZwMBFAUAlqQC2kODR8GBkNVi12dCiw8Z6DNUyV+9ZPGfGROPy60/5lD3SXlSYyLIWJmQBj
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 20:35:38.6456 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9362c93f-471f-4e0e-063f-08df50b3d37a
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: AMS0EPF00000566.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB4PR10MB6069
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--------------ZojsanftyAKkuqhcR0g0Swd5
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit

Hi Dario,

I test the patch with a DSI bridge & I fail to get the pixel clock.

To solve the issue,  I  set  the parameter 'src' to DISPLAYCLKCR_DPI by 
default.

+static int stm32_ltdc_set_pixel_clock_source(struct udevice *dev)
+{
+	struct stm32_ltdc_plat *plat = dev_get_plat(dev);
+	struct ofnode_phandle_args args;
+	struct regmap *regmap;
+	int index, ret;
+	u32 src = DISPLAYCLKCR_DPI;
+
+	index = dev_read_stringlist_search(dev, "clock-names", "ref");
+	if (index < 0)
+		return 0;
+
+	if (device_is_compatible(plat->bridge, "st,stm32mp25-lvds"))
+		src = DISPLAYCLKCR_LVDS;
+
+	ret = dev_read_phandle_with_args(dev, "clocks", "#clock-cells", 0,
+					 index, &args);
+	if (ret)
+		return ret;
+
+	regmap = syscon_node_to_regmap(args.node);
+	if (IS_ERR(regmap))
+		return PTR_ERR(regmap);
+
+	return regmap_update_bits(regmap, SYSCFG_DISPLAYCLKCR,
+				  DISPLAYCLKCR_DPIVSLVDS, src);
+}
+





On 11/28/26 14:10, Dario Binacchi wrote:
> On STM32MP25 the LTDC pixel clock is selected by the SYSCFG DISPLAYCLKCR
> mux, referenced by the "ref" clock of the LTDC, whose reset value is the
> LVDS PHY clock. As nothing programs it, a panel connected directly to
> the LTDC gets no pixel clock.
>
> Select the LTDC kernel clock when a panel is connected directly to the
> LTDC, and the LVDS PHY clock when the LTDC feeds the LVDS bridge.
>
> Signed-off-by: Dario Binacchi<dario.binacchi@amarulasolutions.com>
> ---
>
> Changes in v3:
> - Select the pixel clock source only on st,stm32mp255-ltdc
>
>   drivers/video/stm32/stm32_ltdc.c | 55 ++++++++++++++++++++++++++++++++
>   1 file changed, 55 insertions(+)
>
--------------ZojsanftyAKkuqhcR0g0Swd5
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: 8bit

<!DOCTYPE html>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
  </head>
  <body>
    <p>Hi Dario,</p>
    <p>I test the patch with a DSI bridge &amp; I fail to get the pixel
      clock.</p>
    <p>To solve the issue,  I  set  the parameter 'src' to <span
      style="white-space: pre-wrap">DISPLAYCLKCR_DPI by default.</span></p>
    <pre wrap="" class="moz-quote-pre">+static int stm32_ltdc_set_pixel_clock_source(struct udevice *dev)
+{
+	struct stm32_ltdc_plat *plat = dev_get_plat(dev);
+	struct ofnode_phandle_args args;
+	struct regmap *regmap;
+	int index, ret;
+	u32 src = DISPLAYCLKCR_DPI;
+
+	index = dev_read_stringlist_search(dev, "clock-names", "ref");
+	if (index &lt; 0)
+		return 0;
+
+	if (device_is_compatible(plat-&gt;bridge, "st,stm32mp25-lvds"))
+		src = DISPLAYCLKCR_LVDS;
+
+	ret = dev_read_phandle_with_args(dev, "clocks", "#clock-cells", 0,
+					 index, &amp;args);
+	if (ret)
+		return ret;
+
+	regmap = syscon_node_to_regmap(args.node);
+	if (IS_ERR(regmap))
+		return PTR_ERR(regmap);
+
+	return regmap_update_bits(regmap, SYSCFG_DISPLAYCLKCR,
+				  DISPLAYCLKCR_DPIVSLVDS, src);
+}
+</pre>
    <p><br>
    </p>
    <p><br>
    </p>
    <p><br>
    </p>
    <p><br>
    </p>
    <div class="moz-cite-prefix">On 11/28/26 14:10, Dario Binacchi
      wrote:<br>
    </div>
    <blockquote type="cite"
cite="mid:20261128131125.2141352-24-dario.binacchi@amarulasolutions.com">
      <pre wrap="" class="moz-quote-pre">On STM32MP25 the LTDC pixel clock is selected by the SYSCFG DISPLAYCLKCR
mux, referenced by the "ref" clock of the LTDC, whose reset value is the
LVDS PHY clock. As nothing programs it, a panel connected directly to
the LTDC gets no pixel clock.

Select the LTDC kernel clock when a panel is connected directly to the
LTDC, and the LVDS PHY clock when the LTDC feeds the LVDS bridge.

Signed-off-by: Dario Binacchi <a class="moz-txt-link-rfc2396E" href="mailto:dario.binacchi@amarulasolutions.com">&lt;dario.binacchi@amarulasolutions.com&gt;</a>
---

Changes in v3:
- Select the pixel clock source only on st,stm32mp255-ltdc

 drivers/video/stm32/stm32_ltdc.c | 55 ++++++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)

</pre>
    </blockquote>
  </body>
</html>

--------------ZojsanftyAKkuqhcR0g0Swd5--
