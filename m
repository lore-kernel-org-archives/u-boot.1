Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38270606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 18:44:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ruttmsvD;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=C3NCiRGQ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1443F6071C;
	Thu, 17 Dec 2026 18:44:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GGsimM9Don1t; Thu, 17 Dec 2026 18:44:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5D881608B9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797533062;
	b=EvwBczbW7OZaP3cy0b2WwF+1W7D6t81dclcIria7xD5BTAZ4JQHtKvnHVplsGWlKv1QZ
	 6l3DTWNW3QztAnOT05cwpHIWdL2KqoJ5O2NJqrH4CmKCzJ76Twz+9fuUso/oP1eRvM6BM
	 m9cpbsuYzjpGfPCvOKtrJDx09o0w1Y6+NMlbfqV3BBQrar0AJSLJUFhz5Wc4LdDkYFwJz
	 8fTe28M6DAo2C6Z3i5OdXExvNyCAWmm0t9fpvKU8ZPilWxo5FRiIvOQVjzKJVLt0+IQ5I
	 oq+o3XpG4oNS/QiS1NyzzvHfscE7YzKRg8PfpnJ3O96SFWxLpmNGbisCfEORe5Zhn7A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797533062;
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
	bh=9ZfGmW4g8TBpFg/gS850fgyfnfL0Uo+Fp/q2PKx8DfY=;
	b=hTOgT7CHAxeDJsDkrUEjNhSW95DDNRqv1AFyBNWr3Tf7URDL9BZRK20DKognNRndnlsF
	 sxY0JAoaVY1U8ZcjSyM6UGpT6QVmF3Pn0BwOpYJOnnt06MPLkyy10/sZWfiEhXzSakN49
	 /eIl0WSaP1Gr5vnZ94TxK3OGOVR1M4dlcKyz48I1265ohIibtT4IFMS46drN/9HRynNi0
	 dTIuLg3cLNT42aQ23DHgVl3hxfatIb/FSblBxdFlwzwQQEOmoo9E9vDagMkmNVUyauORu
	 ziiXKd3xO380RFJIaZGUIfRf0998qogc+uwFTud14QZ/GcvFrcRum41ZdIIhbtSBNdA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797533062;
	bh=9ZfGmW4g8TBpFg/gS850fgyfnfL0Uo+Fp/q2PKx8DfY=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ruttmsvDVQg27unVMV+Xnqy/g+EGrXhtAR+ERSL+4anpcrpJQILgqp2rbNeLAthjv
	 J6qtGK5iBZ/H804MFe6dKq4mLe4ZXdhuVVnfgIAl0W1iJtvU9o7Hcsf6DCne6G/qTW
	 9KCXdE4bS4b+Q23/OupmiUFwKq0AwVcdQEvZq11byp+lvl+Fik01+zFGPRXEff4Muk
	 2pL0OQkes9iajewb+HFfgvZpVYw++4vlAyCeW7bbet5ACDfN8Z1jORhyl8zKqBaUmD
	 Rfh79kbVQMq7LnQZkRbNq32whhItmcljTHWLJrxze4lObz0jvHhpeusKue21FWki4A
	 5HLuv6KIOkb9A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5D881608B9;
	Thu, 17 Dec 2026 18:44:22 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 38CE7F3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 18:44:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1E6274008F
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 18:44:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EvxrMLpleXrP for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 18:44:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 81C3140060
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c207::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c207::3;
 helo=mrwpr03cu001.outbound.protection.outlook.com;
 envelope-from=patrick.delaunay@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=C3NCiRGQ
Received: from MRWPR03CU001.outbound.protection.outlook.com
 (mail-francesouthazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c207::3])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 81C3140060
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 18:44:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9ZfGmW4g8TBpFg/gS850fgyfnfL0Uo+Fp/q2PKx8DfY=;
 b=C3NCiRGQ6i8b4Ltu0tJs1jDJq6XycvLENrirORoc8aSsz0dzXu1PFmt0oTO+7ReeKvpwyjVo8qPHxv1gT4LHNt4uUQ6U1rzB0IOos/jGlrRVsK7/uDzoQqT8kcoVrT9JP9bjyjdJtncrGLvZztP8DfO7FD3nRlZJ280v3ZM4OyDNJCc7t49NKbSyKym1356HW/4Sy37t85W8o/KywNLJ7EX1HVW33j33D2xe59SEVqSGzRjsOP2PhL+rFwH4C+sPkTlU/TAndsem4r2+KOgpkLSCEFUdJ9zZLSPcwvvod0pMTGQtvZYwUcIKGEuaHBWCmPWYJxB8OiX+bRFNm432TA==
Received: from DUZPR01CA0096.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4bb::19) by GVXPR10MB9800.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:150:31b::24) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 18:44:12 +0000
Received: from DB1PEPF000509E2.eurprd03.prod.outlook.com
 (2603:10a6:10:4bb:cafe::76) by DUZPR01CA0096.outlook.office365.com
 (2603:10a6:10:4bb::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 18:44:12 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DB1PEPF000509E2.mail.protection.outlook.com (10.167.242.52) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 18:44:12 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 17 Dec
 2026 19:45:47 +0100
Received: from [10.48.87.100] (10.48.87.100) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 17 Dec
 2026 19:44:11 +0100
Message-ID: <1bd0929d-e6e9-4e8b-9775-b3c056bc8c30@foss.st.com>
Date: Thu, 17 Dec 2026 19:44:11 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] misc: stm32: Add STM32MP21 support
To: Patrice Chotard <patrice.chotard@foss.st.com>,
 <uboot-stm32@st-md-mailman.stormreply.com>, <u-boot@lists.u-boot-project.org>
CC: Tom Rini <trini@konsulko.com>, Nicolas Le Bayon <nicolas.le.bayon@st.com>
References: <20261216-upstream_stm32_rcc-v1-1-ded15b095339@foss.st.com>
Content-Language: en-US
From: Patrick DELAUNAY <patrick.delaunay@foss.st.com>
In-Reply-To: <20261216-upstream_stm32_rcc-v1-1-ded15b095339@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB1PEPF000509E2:EE_|GVXPR10MB9800:EE_
X-MS-Office365-Filtering-Correlation-Id: bf4b5290-4ed7-4d19-1188-08df5c6dbe80
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|36860700016|23010399003|82310400026|56012099006|11063799006|261009223027099003|22082099003|18002099003|261102123227099003|261022105027099003|261028144727099003|261021121427099003|261026140227099003|261021123027099003|261021135927099003|10067099003;
X-Microsoft-Antispam-Message-Info: jp1xRHJQ0allNRbbYc8wn/Eq3OXwn5OEvvxIevae2zT4sBdhtwJ+bGv+TjyYWDPFM2O0qHebhaCRclXvXpBSFOyg3803jJ1ModM+sCYUsS/JV3FxlwD1WZeejDBhQkdcVBJILEMzyObSIRV7fLlv3XAC+esArImZ8P981a+CSTO6vtpVmVAX4xYJKa3crNG8pBvAC1+vio4lNTEA2VS339DbME1u75gh7WBZJbmBOrPw8FSq1N3weOee7YLsgIQklIer+ESmfrGak2UaSR5dbit+/wiYnfaAh2gKHId5HpLInRaD3oELC3yWYLQy7wYSGFtcnMOmy/enf2ydPsr1lb3eCZgyOSodO8z534uMsL2t9qlV6q5MAFydzyeEYAkG+GMs2f/pqnKtLj1cfiGZApv2xhdFK7AXkPUoZ2f4JSa44b/vzkkI8k2m3DEepbB+qoqNTrlAtr4ajPuq1WrkI4E8Z3k9K8bHTz+C9AftuKpzrLH7P8np5CnPWy/rXsUwxPLhlr+pH73FBxVlLBNPlj1sSoxTQA/D4hlIlx3E2GGkEnnzxGOFCEUhDp7dDYEVJzirD2E4xAwX80ksxP0fJfZkIi9CyFuxFfE5UoAFk86vm81TRWy/g+TiociLlbKjbhRu//o3XscFbDTy9R07fxKdO7KsP6wn7vhFpdldpSyXrIVN8XYo0dQd0JyJxGxFbZhSbiKdnWYGrFjJfkgwiw==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(36860700016)(23010399003)(82310400026)(56012099006)(11063799006)(261009223027099003)(22082099003)(18002099003)(261102123227099003)(261022105027099003)(261028144727099003)(261021121427099003)(261026140227099003)(261021123027099003)(261021135927099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: CGOJWhidAzFKSPqdho/5xIpYEFoXyyXKgEkeqeTjgaFjOZ9o6kDm87pwod2WjPK1QE1Ao28myJMVCjZtuFli500EDmESIFtG2u+siOJegratVWx7lJ+EYGkDwnczTcObuVaTfbdDpzCPXBxZlcNCp+jqSrbcOLz7bU1SiMZ1J+BLa5ZAUPGLbcwV1+sxHpYdC0ZKUhV8n3UrhFfLfe3oM+7f/p0Z1WuWpYKj96zzGfpdif1H+6lxW3h4Ep5H8QMLdhUSl944pyJegqTmwHc6GC5CtpBmfx0cMYEopErYuaEZ2oyXD3RwlC6x0FxUHTDdkf5DKq//p4OM2ymhhLxJalhvxJkP9wwThnhJaJ75IjuxQH265hUSW5QDXmqUCmWtk3a2sE+HFqmkYaYZoXLR3cXAEYfds/qnpG4lLMweCSfZtDm5QzOrvsl29+KuSyP5
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 18:44:12.6066 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: bf4b5290-4ed7-4d19-1188-08df5c6dbe80
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DB1PEPF000509E2.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR10MB9800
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

On 12/16/26 10:45, Patrice Chotard wrote:
> From: Nicolas Le Bayon <nicolas.le.bayon@st.com>
> 
> Add STM32MP21 support.
> 
> Signed-off-by: Nicolas Le Bayon <nicolas.le.bayon@st.com>

Minor: use the correct mail <nicolas.le.bayon@foss.st.com>


> Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
> ---
>  drivers/misc/stm32_rcc.c | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/drivers/misc/stm32_rcc.c b/drivers/misc/stm32_rcc.c
> index 15bf69f7d57..ece211af80c 100644
> --- a/drivers/misc/stm32_rcc.c
> +++ b/drivers/misc/stm32_rcc.c
> @@ -47,6 +47,11 @@ static const struct stm32_rcc stm32_rcc_mp13 = {
>  	.drv_name_rst = "stm32mp1_reset",
>  };
>  
> +static const struct stm32_rcc stm32_rcc_mp21 = {
> +	.drv_name_clk = "stm32mp21_clk",
> +	.drv_name_rst = "stm32mp21_reset",
> +};
> +
>  static const struct stm32_rcc stm32_rcc_mp25 = {
>  	.drv_name_clk = "stm32mp25_clk",
>  	.drv_name_rst = "stm32mp25_reset",
> @@ -91,6 +96,7 @@ static const struct udevice_id stm32_rcc_ids[] = {
>  	{.compatible = "st,stm32mp1-rcc", .data = (ulong)&stm32_rcc_mp15 },
>  	{.compatible = "st,stm32mp1-rcc-secure", .data = (ulong)&stm32_rcc_mp15 },
>  	{.compatible = "st,stm32mp13-rcc", .data = (ulong)&stm32_rcc_mp13 },
> +	{.compatible = "st,stm32mp21-rcc", .data = (ulong)&stm32_rcc_mp21 },
>  	{.compatible = "st,stm32mp25-rcc", .data = (ulong)&stm32_rcc_mp25 },
>  	{ }
>  };
> 
> ---
> base-commit: 712d0bbff4b2207016df51e061209bb59ebbf5e1
> change-id: 20261216-upstream_stm32_rcc-7f4a4bd84877
> 
> Best regards,
> --  
> Patrice Chotard <patrice.chotard@foss.st.com>
> 


Reviewed-by: Patrick Delaunay <patrick.delaunay@foss.st.com>

Thanks
Patrick


