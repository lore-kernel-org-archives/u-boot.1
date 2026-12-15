Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58B53606A324
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 09:00:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=nHUN9bIV;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=XPWa0E0d
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id CED6C606D9;
	Tue, 15 Dec 2026 09:00:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZtKesAxl6A11; Tue, 15 Dec 2026 09:00:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2214660600
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797325233;
	b=irNKIqUGe9C5cE3VdqwwrAtgB4wDTTO1hKBv/E4acln2AKsjPx4BQEl9rSd+Iz/iPv3v
	 gYbLcetR6kc4CFz5QUogWL6Wz5gc9c4eNr63J1vyFv5JBy7n8rUN5diBdHdIC0GddcxSX
	 hWiDy43hgAMSVKnCEnGAqJh6N9NTNkQ7pQ9QZh+6KR94Tmj6h/0VRNNYm7wjo7uoXnK0i
	 hn5yuSTFLDMHRDXkcLRmt2n/rVurkTNZGqjgdPlYJhGFcGVhVMkF9RULrZtGIowFY/OD+
	 W9goZabjEE8jkeSVXgUsjYSctJhU2fmBKk0jQ0QcCxcce501WFUUFAGOgImOhhKAZyA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797325233;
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
	bh=MkiPqUP8zsZnZDa2EoRjKCto0hf+jT1GoMugN8IenFQ=;
	b=FTbtiA48IRj7H1W1MUWYmuQZDobufD+/HFNq4qB65xPUzCSitxlyssWN3jf3V/qlEKgv
	 DUpMT/YwFRwnkq4CE+MpYMFbam3/kZliW/QmE6FkqYLKIUb9LFT+kLqMgmB3LfJs1d9VW
	 fUlJcv4iOxAGZ8QOXkVwR9NCtAbG1Jq8vPHU0ag62Fejr5RdfQ6XnlhWr5mBKq9tj++wN
	 VO4OkX6QBDxP3Lrw7+p4ts9e1MoajX5v0C43ribcSeoHHZ6mSXHa7nc86m1RCa0ut4T4Z
	 wXK47GRqnUhv289VRvsdjXyYi0BfqVGebsLlhVWB5xTSe8tGdxYMsZ1evP7p4+ASzDQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797325233;
	bh=MkiPqUP8zsZnZDa2EoRjKCto0hf+jT1GoMugN8IenFQ=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=nHUN9bIV3F9DB1inCi450fVwLrhYXF+tyy5k6OYpJP63p7Fpeefo6/upPaPsmngh7
	 QMTGUd+2e22Io51FL78SGD8mGzzCpG/umuTSH9qJaQlDJRDgEDMOCaaxF22VuCALK2
	 W62CWb8jK1dzuiucBNnaJqhdjbUISGtkTg9A3iurupG52LpVc4A4sMjGnH759I4KHU
	 LsY9VfjY53ZwFPLjpJySQJWiICWmFzkngdHnVWlUVSMd5FManhGktw2wzkO1lJ/2p+
	 HBZNbwukdckp+4usnUOvfhRbJa8Ra7gUXJyzua0Qxd5FLUToDj+GwVz1itBdP9fxxf
	 V5M/bK+4UgAUg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2214660600;
	Tue, 15 Dec 2026 09:00:33 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id ACB9D25C
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:00:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 92CE5405F1
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:00:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id v2LE72vDayoK for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 09:00:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 020AB405A1
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20a::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20a::7;
 helo=pa4pr04cu001.outbound.protection.outlook.com;
 envelope-from=patrick.delaunay@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=XPWa0E0d
Received: from PA4PR04CU001.outbound.protection.outlook.com
 (mail-francecentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20a::7])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 020AB405A1
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:00:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MkiPqUP8zsZnZDa2EoRjKCto0hf+jT1GoMugN8IenFQ=;
 b=XPWa0E0dsIhPz0v3c3GwAwuvC6Z5iRMkFtkJNQtsjb/NaP4ayybzIxSrYplUaeAJJvCgVMM+LJo3tANXAh1GMY59BmW6HrxWigXx1EQLisvIGePB0l7AJZbaJtT6wLGusV2zPWZTkIEsOnbMdLFC41jRh5LLLc400UlCJPcnH3lx0ZYmP6tfjZ04vtrTsL3+7qI0odatVtW4nGaB8O1QVFWk11s9gyWBV/C35lQJxR/SVNtrOGffSb3rgCMiVn0OEV/tITIwSIiM8RSBXz1l9CU0KutWjH7qP5GUX4NTGf26JESZx6jfuF183p60ixtXFspZTRzs3Dqhuk6IwRy0fA==
Received: from AS4P195CA0020.EURP195.PROD.OUTLOOK.COM (2603:10a6:20b:5d6::7)
 by MMZPR10MB517729.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:190:33::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 15 Dec
 2026 09:00:24 +0000
Received: from AM1PEPF000C1ADB.eurprd02.prod.outlook.com
 (2603:10a6:20b:5d6:cafe::82) by AS4P195CA0020.outlook.office365.com
 (2603:10a6:20b:5d6::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 09:00:24 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 AM1PEPF000C1ADB.mail.protection.outlook.com (10.167.242.106) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 09:00:24 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 10:01:43 +0100
Received: from [10.48.87.100] (10.48.87.100) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 10:00:09 +0100
Message-ID: <ca767336-303f-45e9-b1dc-834f736dd7c6@foss.st.com>
Date: Tue, 15 Dec 2026 10:00:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 01/10] configs: stm32: enable SYSCON for stm32f469-disco
To: Patrice Chotard <patrice.chotard@foss.st.com>,
 <uboot-stm32@st-md-mailman.stormreply.com>, <u-boot@lists.u-boot-project.org>
CC: Tom Rini <trini@konsulko.com>
References: <20261209-upstream_enable_syscon_for_mcus-v1-0-f0c23b9902ec@foss.st.com>
 <20261209-upstream_enable_syscon_for_mcus-v1-1-f0c23b9902ec@foss.st.com>
Content-Language: en-US
From: Patrick DELAUNAY <patrick.delaunay@foss.st.com>
In-Reply-To: <20261209-upstream_enable_syscon_for_mcus-v1-1-f0c23b9902ec@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM1PEPF000C1ADB:EE_|MMZPR10MB517729:EE_
X-MS-Office365-Filtering-Correlation-Id: 509760ab-2493-4081-f2ec-08df5a89db38
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|23010399003|376014|1800799024|56012099006|4143699003|11063799006|261009223027099003|22082099003|18002099003|261102123227099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: y08RDFRTcikldgoLnrabV7KEt7tB67Y235gShs1MOeDL33mMzIbAVYinORApuCQw05ZFNsPnJX5y3vNQgYEZZT1M2n3VIjEqf9MmLWUTyfbKeizBSKOSuCSft+2ps5wQdR5b7Bp9Hp6Ii9GUTUBbEmlDQ5TodPZWSBWI4/D31jGYA2wMCgH4Z90qb/e8kp05wvxx+7eOMWBi+JFrXAp0BeV55H0wmQFaQie6KDVw6iBURLVpIj0F/h//or6nmWxCywiqKGkNDSwY4NDfzkyACqobPai7m5HLblBBVOymgFIp+m4sMj3aqMe5C7Zoft+7Gd8KJxyW4KdvPJSKGpUimpR2M17HXl0PsE5PPVZtq/1MCJkB4vpffqAv082OR1mgz6RTKzWiC9LrId9DsoRBNrGTFWf/M3JkcVPtRecB+ynPrjANcFt8k18HQ5o5bvl2S4r39x8fEsq5o4MCHKzB+C32v9ITBZpZTEQxOeZ7vJLAM8zAiYjTMVNTll0fUjtV4OpP9tSLq7QHzsRmeNhVDhmzluVZewlYp6dvll84TSzgdqqvZHbHx6hLf5ZwA5NnYLFuxaS8fG2LSSQ17cnbnn0009yRO2f4bLgKWPetqCPWHKMwSYcGhb5rNCfMKaTiG+/nMpuiSq/LmPJZAHZ0CAP1n1Wbx3Bsh+liJT4+8GnAnLAI465p3KsLR2m2C7z83XfNu6ZFN9RPpLa5FFprnA==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(23010399003)(376014)(1800799024)(56012099006)(4143699003)(11063799006)(261009223027099003)(22082099003)(18002099003)(261102123227099003)(261021123027099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: GurrsRfQaUTkmBiXPOjw8JKhS9DUsORGqwlklPcD5m8p2jG5Xe3yebg/3YRVDUGr29kB96f6jA+R7yicXC9drqHKD2FU4W9zfWzRD8fbwEgo1yhQEx+yMFDGUwL9KBM5vCf2WTsTBm+URH4Ou9Zx17XuW62pzmyhSpxpIm06/eIKDggAPT8tDXTVXCpy8Wpf9IyEcT6AEzJflyABd9wp83oiAsoOqmMTq7eClVmIZMoUI7um6gtpD9tIWqW8zkwL2dwBrRKm6NlZcneYRIRkLQ00iIArYLiJRwxxKNdMvyHs2Jn8w8gqdeSzGYadfhFJQrnwW6PyRCaJhdkZ51tv3vbOOTz4w3+3VxDyLFqR08XQ8hjZ26Zik42/Hy3wegT3zhuY8dmSJsTRkQGSuTZlFb/SchegZbt4FEA0zkrZiJpk78ZohbiGcMLqgttSZQmq
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 09:00:24.3971 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 509760ab-2493-4081-f2ec-08df5a89db38
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: AM1PEPF000C1ADB.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MMZPR10MB517729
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

On 12/9/26 17:22, Patrice Chotard wrote:
> Enable SYSCON flag to prepare the ground before pixel clock source
> selection update in stm32_ltdc.c.
> 
> Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
> ---
>  configs/stm32f469-discovery_defconfig | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/configs/stm32f469-discovery_defconfig b/configs/stm32f469-discovery_defconfig
> index 37e48698123..97847e1c812 100644
> --- a/configs/stm32f469-discovery_defconfig
> +++ b/configs/stm32f469-discovery_defconfig
> @@ -29,6 +29,7 @@ CONFIG_CMD_TIMER=y
>  CONFIG_OF_CONTROL=y
>  CONFIG_ENV_RELOC_GD_ENV_ADDR=y
>  CONFIG_NO_NET=y
> +CONFIG_SYSCON=y
>  CONFIG_LED=y
>  CONFIG_LED_BOOT=y
>  CONFIG_LED_GPIO=y
> 

Reviewed-by: Patrick Delaunay <patrick.delaunay@foss.st.com>

Thanks
Patrick

