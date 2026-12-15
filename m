Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F14D606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 09:05:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=NdtgkHmB;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=ZOiDWs8g
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 14D1C605FA;
	Tue, 15 Dec 2026 09:05:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FL8xwf6dBmsL; Tue, 15 Dec 2026 09:05:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5B2BD6061E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797325508;
	b=RmN7qsxzOLugzFoWQVzy6UnzvnzHWDl3HFVkZyejuWs6jKEdGts7ca5hcf9rTAih3jPC
	 gRDsHDpFNsW4x5ohVOR1nVOM2pI2Pi+F5oDljqXWKMbRw2hftOyH4Ugb8cAnD3QAyXhIQ
	 aQLM3AC+ZHkD+x8u4SBNdVfrYurHI50GSbMiiJ9Ray8txioqXA1Pq5fq9eW6/P0TF1F6Q
	 IBPSU5SMH0XgdWunV6Vj19PwfPXKBUQ4gCvrQPHbvOxcpE3Y67C4mbNbzSUiiN/JQErFS
	 jQZcip4KPhHAdB5xIhEkxRXXrmFf59qmII15jR+FnA6WmAp6k6Pbx/FC9cau7BIxqdA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797325508;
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
	bh=P1BkiwebNwVRZfCe1RuL6kYpk1Ydth6zIe1u48mLH3k=;
	b=bW91jDmyFlwMsroxI6dvnkRFW4DjODkNdqqa2vEhShvlWKaooU6Tiu/fR2UJ/Lhkxax1
	 LxpYgQvwFy1LaD8G/TouD/K19o5y8L66/tjprI3NXBVkDB+hUup2UW07lFldhoSlLKlTH
	 jtgShPDb0QF6yCA03urMQs5/RENBK9L9qtmwF7qnTCT+IbKQNTSXExINuMydm/emic4a1
	 dKkvqp/GZ0amE3XLRKjZ2IpPRyi9s7B2+rPwyNiFyKehsls6wTCcGDIn7j5eTz5YL/Nx4
	 uTXG1w1B+/+oZC8I9jgyNI8kKXLrw7ZOBNMdMzIFRYj4U7QTSUNBLhv/T6wGLVH+6zg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797325508;
	bh=P1BkiwebNwVRZfCe1RuL6kYpk1Ydth6zIe1u48mLH3k=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=NdtgkHmB9clUg0QIZwFPSo49ULfIu6SC/kcKOWBx5+vt6D3uAKvSesLEOuh2Ia9WR
	 zV16OH6Lgf6iC6XOijej5vujRfcW0V/8DDdXJi8ZEaGakOlPBVCTbPgACs5zuBrzvb
	 xGuGabMQj/bAMx2iYS/cBa/A2/+gNh34a59p9+L4KiCXYBaU6QHgnzTTvbDX6VB4sq
	 d2Pc0cSjzNfl1jR5Z5M9jKQBOyMeCLlMmeN21jU9dqVOmYY0gKBjnf0/MmORVMUvRf
	 2w8fyt6vU77B6giLXRo/+Fb98uqtLL5sRFWENeCtKlCT6AIz/WZHHPHT7pQOM3uTpU
	 0mgEJkjt+arrg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5B2BD6061E;
	Tue, 15 Dec 2026 09:05:08 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 437E425C
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:05:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 34F1A4005F
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:05:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9r6aqyZklldQ for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 09:05:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 2B0F240042
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20f::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20f::7;
 helo=osppr02cu001.outbound.protection.outlook.com;
 envelope-from=patrick.delaunay@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=ZOiDWs8g
Received: from OSPPR02CU001.outbound.protection.outlook.com
 (mail-norwayeastazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20f::7])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 2B0F240042
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:05:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=P1BkiwebNwVRZfCe1RuL6kYpk1Ydth6zIe1u48mLH3k=;
 b=ZOiDWs8gGNAJKI0FvpAn2h/PIYZf6ObCkzBZFjl2rMm1mj1PeWpBV9fPxB7Boq62QtvHg8DNIGGBy8K1ZGbVstDMknP+f2rUGJ3cEX4/42Kmktey9Gj4DiWMWnCIBOue4DHWp7n0eXoHqGfkJLgxL2IOhApA7rTPUtcUkKlSO/JOo636Az0PFeYDrXOzxBWRnB4k1LNTzDPI5Gu9BYsdbCKoPYHkqkTAro47MilSdmderWSPcM/R9SMbVyezQHKz48lerH3BP8ttHmEsP0OKX/lrGIw4R/jK5sN+wwH9BNP13bHsZ6Ii3XwuVeNilp1N2whEZuPFiyqx0EwZAitbFw==
Received: from DU2PR04CA0158.eurprd04.prod.outlook.com (2603:10a6:10:2b0::13)
 by AM7PR10MB3745.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:14e::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.6; Tue, 15 Dec
 2026 09:04:57 +0000
Received: from DU2PEPF00028D09.eurprd03.prod.outlook.com
 (2603:10a6:10:2b0:cafe::10) by DU2PR04CA0158.outlook.office365.com
 (2603:10a6:10:2b0::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 09:04:57 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 DU2PEPF00028D09.mail.protection.outlook.com (10.167.242.169) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 09:04:57 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 10:06:19 +0100
Received: from [10.48.87.100] (10.48.87.100) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 10:04:55 +0100
Message-ID: <1c8f8092-07a3-4b43-aad3-cd4601a6bf04@foss.st.com>
Date: Tue, 15 Dec 2026 10:04:55 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 06/10] configs: stm32: enable SYSCON for stm32746g-eval
To: Patrice Chotard <patrice.chotard@foss.st.com>,
 <uboot-stm32@st-md-mailman.stormreply.com>, <u-boot@lists.u-boot-project.org>
CC: Tom Rini <trini@konsulko.com>
References: <20261209-upstream_enable_syscon_for_mcus-v1-0-f0c23b9902ec@foss.st.com>
 <20261209-upstream_enable_syscon_for_mcus-v1-6-f0c23b9902ec@foss.st.com>
Content-Language: en-US
From: Patrick DELAUNAY <patrick.delaunay@foss.st.com>
In-Reply-To: <20261209-upstream_enable_syscon_for_mcus-v1-6-f0c23b9902ec@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DU2PEPF00028D09:EE_|AM7PR10MB3745:EE_
X-MS-Office365-Filtering-Correlation-Id: a9dd7105-6c96-40a7-2a28-08df5a8a7e17
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|23010399003|376014|1800799024|56012099006|11063799006|4143699003|261009223027099003|18002099003|22082099003|260925022911599003|260925021311599003|260925021911599003|261102123227099003|261026121527099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: y9vmiIODtaBcE7WDX9hCokl8L9T37PlKxguJ+kXoRiodzGqNvWOwYwVxuX0/E97O+iXHDxTElShIvS5taLLN+JgbGscw1IX4gbaJbZF+cvkdBZyxTk32WcJWrowOH8VvZqANcFeuzCtKodNhfiCL8sPb/LbD9XujBQ/lJ8IES1WJvJ7nnJY7eBpMczZ9pxC4rSLuJo8FBGcIjS485nxIVQdE0jbSDPYJVjIvmX7HizMh3lXHHwdhdgfkfSQ3IlBRkDf/Dbob/nKovcA8gYj0EJf+MsT7HwM6aYMa7FJIK7tTMs4FWvroKpQQDeBclS1z6VYq7aYsuzevLOYQ1fwHWfBqNp/fudJ32hr7fy/37v/AzzJqMxy8ws0wezA/5JI8piLUhnE+jH1OMoLNAOPn2bN4KAbImxCbQENW0XilAiRkimLb1IcOX+VDPX+yEoul3pPRxNVBvCUyQ20UJtMOApb+OxBBuZeMZ/znrDWZKQNqR2SiiHzWVmGmVFKdI4iux9QL/msS8wPSOK5MvfBfxpQ6L8dSx7GGqa/OFXdw7y5a4ohrPfb1TMf5ZRIMkV5L2k3j6Dj6iMGLIQqkOQzT966ZQ9XruYiRZmHb9lMdUeYbCMmYt5TwquPOErlweoJwiraSpga1PmLaz6LU4L4/rVBJFC2BFdtJuiKcyKUE2TLePvg8tYYbcPvTqxAAKnsAz8uIZP2l3IxGjrEcUDJZaQ==
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(23010399003)(376014)(1800799024)(56012099006)(11063799006)(4143699003)(261009223027099003)(18002099003)(22082099003)(260925022911599003)(260925021311599003)(260925021911599003)(261102123227099003)(261026121527099003)(261021123027099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: RvCZE1Xv8chO1luigdHx9h3iDOJ/645dKuXPJHZpCcKZoXUUXjCV7Fq08ghfgk8FyhePzsdqrjs3DTxlnUVjXU3D+vjNypAo6ut8rGYwTLEDpYAhRAWfbWFOEeRK60XeKfe8DkRc8Iaa+TgXtAgHg6uVo8TDMXQkO3LZiNVHZBgxmfZ+JbQD0VUngCBBxHZxPi19sWT419Zr3WJNwkVHEyS8iaNcFjzjEU7OgO3o4fKV1u3Bjq1jEXzBp7DhUKYTyk5b0rC6KjnCZBIohpsTmBq8YFchPgcVzLtTVG6Lge9w47APBCA4U7LfJGMSc3FOlGefIeWDqCKQETFnTQ1a0plc+8R2D+t5mkNR9L0077RyDwJoQLobo3x+y+LMbEARyqwD7AZwhXNQEhNCYs6nbgg7FQ7bJCCogse5PqOih4w7UWgmXTITehG25UFSB/PC
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 09:04:57.6169 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a9dd7105-6c96-40a7-2a28-08df5a8a7e17
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DU2PEPF00028D09.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7PR10MB3745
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
>  configs/stm32746g-eval_defconfig | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/configs/stm32746g-eval_defconfig b/configs/stm32746g-eval_defconfig
> index 8810525086f..1dad8296fc5 100644
> --- a/configs/stm32746g-eval_defconfig
> +++ b/configs/stm32746g-eval_defconfig
> @@ -37,6 +37,7 @@ CONFIG_OF_CONTROL=y
>  CONFIG_ENV_RELOC_GD_ENV_ADDR=y
>  CONFIG_NETCONSOLE=y
>  CONFIG_NET_RANDOM_ETHADDR=y
> +CONFIG_SYSCON=y
>  CONFIG_ARM_PL180_MMCI=y
>  CONFIG_MTD=y
>  CONFIG_DM_MTD=y
> 

Reviewed-by: Patrick Delaunay <patrick.delaunay@foss.st.com>

Thanks
Patrick

