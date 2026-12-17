Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CA93606A323
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 17:39:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Z2Hu51FV;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=hiW3Ev70
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 359D882024;
	Thu, 17 Dec 2026 17:39:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mBmAhwVoPvGS; Thu, 17 Dec 2026 17:39:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9074F82167
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797529185;
	b=Mpb1IlNJySDFCQQJI7mbALLvup1GFU/1bvrtGgVi6QU57JuuIt8ws0RGZGtr3CBU+sum
	 g63sS78gwMYrZgsDS9u3edO6XKbwCFPcIEBcNhGXAvxPv+iYVp5PvA9WD0yeOQ6qiQ3+Q
	 UWGZ1QuMlGfbWy1hmi1DxZqAe+yxgzoTKCjioZ3eszuBWxBWIZ2nx7U+4v8LAZxEgNzpK
	 0aZJHAHSWlopIF8HiO0Wr+Amge/nhmox5XQjYUHLqIWZCm4CMYZIBwrA4IHTytMR8vguE
	 fufLcfAycYMd1n2vmKgBWZGZskwGPS99voCCAn6Rsf94huw+i/0AMu6/8PBufig3pbA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797529185;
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
	bh=qDLsgeSUY9CQCyA3r6NoBpHvqPVpcMrQFsr1vTe76O0=;
	b=Gjbar92Nd9XNdOBP51hKNx8inZh0cf+CKf8fsRAzec0TcKGGEMoMVcM/KEpsqDKEF6LK
	 sfkoDQ3lcAaV6vzm2a3vx6eF66kCt/bWVFch1EhpU0o6KG1R4GYyWHJ6pEnOPDgY5PK3J
	 /+wLARCR83qGJr6Wayy4JKvCxLUWowW86PFJDoyhvnoy5AvYjRhMmfCVXni84Y5QLBRBu
	 oELavkxCp3Y6RxeCs/0ppjm2vYx68+HRIwvmkktKxdrC0hazSKMsGp4aP/K1Q9eAha4bH
	 joWpgHaq4GH1aodHULRJX1lZg+dJXzjcjFU2JrO+p4tveJvwudfpNtWmThoh8CI6o6w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797529185;
	bh=qDLsgeSUY9CQCyA3r6NoBpHvqPVpcMrQFsr1vTe76O0=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Z2Hu51FVv0CSbaFXGnU0ZdEL94mBm3YJNLC5GdaU7WQ7IEAlNzdBp/D3VLEqIsUxb
	 Lm9THDaw637XaYKTz+WUC6day7YykhNmGMbux22DbRH5qZj9yEfzEuI25V+wQvhenL
	 iH5LDg0FgnjDzYEZlXVY5qLMWoc45bYtgjL9X/JasR9vhTaOtpYH//HzFCc3EqtDQL
	 f+jpq2e3o55luikzQgWqmveEMLTqRB38ha8i55J56CpTm7DqKckbZZC5jAVjw7mejD
	 2UxukQB6jhhdqwculCBPzSnOmENNhiKoZwrddO7UL5iup+F1WzQIeeLaWIVjGNkQrh
	 uyfSlBmKj+0ag==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9074F82167;
	Thu, 17 Dec 2026 17:39:45 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 482DED3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 17:39:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3A36140160
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 17:39:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eWhFKmd20rs3 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 17:39:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org B9F1A4015E
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::5"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::5;
 helo=duzpr83cu001.outbound.protection.outlook.com;
 envelope-from=patrick.delaunay@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=hiW3Ev70
Received: from DUZPR83CU001.outbound.protection.outlook.com
 (mail-northeuropeazlp170120005.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::5])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B9F1A4015E
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 17:39:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qDLsgeSUY9CQCyA3r6NoBpHvqPVpcMrQFsr1vTe76O0=;
 b=hiW3Ev701X8q4pX8iLX3oTLG2H83AEeWrIIpNNGj+BugOAVbnVYAIBIR1qS5I1sRfvZ6hfUAK6cT/oet45H7+dbrZBrsyy1uzBmF+RHajamPPWPFLmfvlLVqoBVJGM1ZuJnsTf5B/hwthZJuoLWWPZ4B38QvofluPKT9lWI+Ro0kJcF/CEoiOuE1UI4jx9JFMhpT+BNl7jA7kB7ktwX1TNCqTZ2COkKidmIKh+DYFIpd7XRoWfUg1ra6UnBw6OVLIOw0uOcyP+sFvBA9/iBA4SCaY4f7qonB6C1RCXfEmg0xPlb5ANGBoz6pELxSedUr3xu/rKqRg0LX2EvPQ9+Efg==
Received: from PA7P264CA0497.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:3da::20)
 by PA2PR10MB8851.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:41b::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 17:39:37 +0000
Received: from ZR1PEPF0000E45F.eurprd04.prod.outlook.com
 (2603:10a6:102:3da:cafe::62) by PA7P264CA0497.outlook.office365.com
 (2603:10a6:102:3da::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 17:39:37 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 ZR1PEPF0000E45F.mail.protection.outlook.com (10.167.241.55) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 17:39:37 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 17 Dec
 2026 18:41:12 +0100
Received: from [10.48.87.100] (10.48.87.100) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 17 Dec
 2026 18:39:36 +0100
Message-ID: <d4ab60f5-9be8-410a-8133-06a06334948d@foss.st.com>
Date: Thu, 17 Dec 2026 18:39:36 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] doc: Update stm32mp1 board documentation for FWU
 partition
To: Patrice Chotard <patrice.chotard@foss.st.com>,
 <uboot-stm32@st-md-mailman.stormreply.com>, <u-boot@lists.u-boot-project.org>
CC: Tom Rini <trini@konsulko.com>, Ilias Apalodimas
 <ilias.apalodimas@linaro.org>, Kamil Lulko <kamil.lulko@gmail.com>, "Dillon
 Min" <dillon.minfei@gmail.com>, Marek Vasut <marek.vasut+renesas@mailbox.org>
References: <20261217-ostub-1906-v1-0-5604f12c9584@foss.st.com>
 <20261217-ostub-1906-v1-2-5604f12c9584@foss.st.com>
Content-Language: en-US
From: Patrick DELAUNAY <patrick.delaunay@foss.st.com>
In-Reply-To: <20261217-ostub-1906-v1-2-5604f12c9584@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: ZR1PEPF0000E45F:EE_|PA2PR10MB8851:EE_
X-MS-Office365-Filtering-Correlation-Id: 0701e558-68e1-4e9c-4442-08df5c64b8b9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|376014|82310400026|23010399003|1800799024|11063799006|4143699003|261009223027099003|22082099003|18002099003|56012099006|261102123227099003|261021123027099003|261026121527099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: hffJCbL3/mdVk0q/mIqMOmpWTjxEdLsG+PfaogIGyjcrruKVHsxfTk9KXuAhp9GdJzR92LSDkK67pfto8141UGDPDwJnFZk0Dk6XzTyy568aiII6GVK/6hO+q74DhLcEadAFPLcmc8C7cB1khzHjbCe+dR44O8J0krpHF+MPrNWBRUsGY6MatbR5iNSVaUTeJVFGEBWHC7dzyGAsqfr6fo5h+jq/TcDW/BlFUac6s1lIUn30rZs9MRG+wjsFljgsqXmT0d2JXPo+z9+gqMgl8L97JVgYtv1IVV2DJdZi7abIR84jzyMA5wb1p5AgmP4CoR465F2JdyO0PBINZONO5KpQBnA/cQ4aaMx6LSXlwmPJKpYzRidP5nOjgCoB3T62BjrLLdWWSiT+8KOzp4MknKOVm3dNAgitf72ck/szavP8ZoR11Sp73xQU6J7ndxNM+e5WHfCbV6f3d/X4RBWxZxrcPmhSe4/JvMjGHppZORsJTsLhNNwtgbuYbZf+2tkbaBvW0hfCQJoiyRxKcn5FSOxbGtxF72fRegUSBguLkhWS3GCHfRPXKIQNXgX6m0Fha40Xq3exow9qJNId4o+IVq3Z0E0VbMiyV9WCMmupBKct5C7O+e9fGg1RivhYNByP7T15f/Y3lW2C0upMg/X2LROOP+/hcUCUR3XM6p4YXjycr7G5c19fnhGh9rr2WguFZdJjuhgLDdxU9mZPniDgiw==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(376014)(82310400026)(23010399003)(1800799024)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261021123027099003)(261026121527099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: sKbpdrGDHkYzeEUHrTEteM/O3k8aTWxe+SJF2lEk9MI/EoR8q9MoWpRw8P0wINGxELd0B0kp8/v0jBifwasLRGH9zrHe/yDOJ6+xLNd+wsGaaA+x5szNRW1z0sBS3AFDxMwk49i6G0FHBIVBoc7Sua7bWChKc7UIYfXAsnqGQIyVCmW9dzyxE2uV+lOXTxKxCoO+8xElkMc9TwwLEbrpRzup0p53p9o6Oi4q9WTt+2f5W0zKcxkvu3tYTQ0/4Zuk5V+3BD1arEN/vfDIdfF6WnJ/MAyaogZrjbfAghqz3MAcBZQ6Hgg50Bs+t9wOrxmogPss3ozgPyOxQXowQWCSXamjPrLC060ylJRKq9PlijZaCBcxFbdvi3p8JP1uml59K/39y36gryhDf/G7IaQGBNlM7xeeHoBh6AODWo86qD/3gkF4Df7bTQo57SospeIB
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 17:39:37.5258 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0701e558-68e1-4e9c-4442-08df5c64b8b9
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: ZR1PEPF0000E45F.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA2PR10MB8851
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

On 12/17/26 13:45, Patrice Chotard wrote:
> Update GPT partition when TF-A is compiled with FWU update support
> (ie PSA_FWU_SUPPORT flag).
> 
> Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
> ---
>  doc/board/st/stm32mp1.rst | 25 ++++++++++++++++++++++++-
>  1 file changed, 24 insertions(+), 1 deletion(-)
> 

[...]


Reviewed-by: Patrick Delaunay <patrick.delaunay@foss.st.com>

Thanks
Patrick


