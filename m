Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3938606A330
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 17:07:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=VHB8raTB;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=UbRSX5bw
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 36B6F408FC;
	Wed,  9 Dec 2026 17:07:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SGQQInW-6M8b; Wed,  9 Dec 2026 17:07:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6399B405A4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796836077;
	b=qlvdzgRyNoO3gO3PLxKOPFW0B9sTvGHtHo4KYVpaUY1tBrhdT+YmvivmhUYmROeRtB3O
	 ro7POZhiJBmbUCgDDU0Zb4MpdGEh+na3Z+dvC0W3dbtSLl/kZF7JW5ZQRQ5p4pAmAtU5v
	 gnISdfjcZVKtCtjBMpMmQjfGdVm6W4nnE647w7qMd6mTKqb61cK0Ofu/4uYtMQoVvOs0n
	 VxtqgNMyAFG/yf/i98TYghkS70BYb0B/TsIxlZjZbVAQl5minn2NTtByBmA+rQdWxd+i7
	 IrbFlh8y9MXdeU4Hd8q+t50Xm8XEQBxaWX1XP/KcnGCWderchkm7hk9U/KhHFWVAmqQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796836077;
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
	bh=BCw6Lp6TBeFOBZy4mf9P+eU6T9jd6zMpOitL6Y/y++0=;
	b=Uy0uja0HiLaaBCwRcIfknS9G4h8BltE4AAZjEYiKWTd3X+28BcYS1dZiLXcPfD62Wpfe
	 RTeMH09sDU5oUFfTbJtbZpLzdlEitkQjemuOFJofgVHc8V4/yyhb7j4IpZ7WgXQQLfx4A
	 KrpHt16tsedTTY+64Bo0cblPEKezEl+StnjizBC1/n1ZhzbbEwDKE3FrmS0BWb0JjnkBt
	 eN92+bFlC3sIlbcWU7ECeernlI80TpGJ5bCQTwLw0VBDPA+fPfvcRhztszqywmyL6L9GW
	 SkxEj3rX+vnNZ0sP/UECM72lWinu7ubqRmXt++ZWWrA2g6GnO4o0vlPCgU1b7PgwrYA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=UbRSX5bw;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796836077;
	bh=BCw6Lp6TBeFOBZy4mf9P+eU6T9jd6zMpOitL6Y/y++0=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=VHB8raTBoYyx+5eF0YVyWHK+JfnD2UHSR0yAj5fASACeVg9wsACGWWzh4sz3ROl2C
	 avKzEZYw/1GTNhHoXKm3vSvNSWNt4eCG9v59UHQGE6Iyz6KTGNrR06/aq5M7ppxAVS
	 iECXzIJGLiAS02GuYw6MdNGQ33PndP+KxILwm3glph5emvVQUK8QhtmYpbvkwXLFus
	 S0u6LGwx1i1TrWCaHAtsQXidYcmWaspeBHF33VU8ZLICCisz0rwdLw85pIE7kHtc7q
	 dDbdsJqfX8IHIySwrtbsGhLnO3I4ZZniqDu2IkP+VqruE6b35EKxZXxa0oVQLFV+9p
	 5WlFMo/9O+L2A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6399B405A4;
	Wed,  9 Dec 2026 17:07:57 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1D54A317
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 17:07:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0EFD140540
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 17:07:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2YjWQHJKbnSM for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 17:07:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 434B2405A4
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20f::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20f::7;
 helo=osppr02cu001.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=UbRSX5bw
Received: from OSPPR02CU001.outbound.protection.outlook.com
 (mail-norwayeastazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20f::7])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 434B2405A4
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 17:07:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BCw6Lp6TBeFOBZy4mf9P+eU6T9jd6zMpOitL6Y/y++0=;
 b=UbRSX5bwmJ5vEVBZWFkcmu2m0RuwdutZ4zVcu5NjA6tHGWCRLWVe9vURlxfAjJOyf4brfAjRbXV3e+Ph7JqkSiQ8pv5UXJNlktd4Bm86ug+wq+vJLwx/eiF67WFNST51xkOcr9VQ6mq/Gy8GxCT+zeKU+NXTM16zTfaWjEvcoAoVDwpPDF7h8y9gtTTclabtUiXrG1icm1lWvVqhwycpunO9BwQbEA39UdtRI11ModesNWAPlqEb+WQQVR26PmRFbGnctBZjVa0ZE73OKjSJa7U7TwDcOd1aOWSfGaMO4LlJEaqjgHo3QNC5r31nszITQ0eG4MdXC+bIckqRe4M+0A==
Received: from PA1P190CA0030.EURP190.PROD.OUTLOOK.COM (2603:10a6:102:4d1::15)
 by AM0PR10MB3729.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:208:185::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.0; Wed, 9 Dec 2026
 17:07:47 +0000
Received: from ZR1PEPF0000E6AD.eurprd05.prod.outlook.com
 (2603:10a6:102:4d1:cafe::5a) by PA1P190CA0030.outlook.office365.com
 (2603:10a6:102:4d1::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 17:07:46 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 ZR1PEPF0000E6AD.mail.protection.outlook.com (10.167.241.84) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 17:07:46 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 18:09:09 +0100
Received: from [10.48.87.93] (10.48.87.93) by STKDAG1NODE1.st.com
 (10.75.128.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 18:07:39 +0100
Message-ID: <eb66d8e1-989a-4235-9f4d-7d1b9dffb9f8@foss.st.com>
Date: Wed, 9 Dec 2026 18:07:03 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/5] pinctrl: stm32: Support I/O synchronization parameters
To: Patrick DELAUNAY <patrick.delaunay@foss.st.com>,
 <uboot-stm32@st-md-mailman.stormreply.com>, <u-boot@lists.u-boot-project.org>
CC: Tom Rini <trini@konsulko.com>, Antonio Borneo
 <antonio.borneo@foss.st.com>, Fabien Dessenne <fabien.dessenne@foss.st.com>,
 Mehmet Fide <mehmet.fide@screeningeagle.com>, Vincent Jardin
 <vjardin@free.fr>, Pranav Sanwal <pranav.sanwal@amd.com>, Simon Glass
 <sjg@chromium.org>, Marek Vasut <marek.vasut+renesas@mailbox.org>, "Valentin
 Caron" <valentin.caron@foss.st.com>
References: <20261106-upstream_pinctrl_update-v1-0-4f3d4f6e97fc@foss.st.com>
 <20261106-upstream_pinctrl_update-v1-1-4f3d4f6e97fc@foss.st.com>
 <79e03975-a4d4-41ed-8ea9-b561e98b9bcb@foss.st.com>
Content-Language: en-US
From: Patrice CHOTARD <patrice.chotard@foss.st.com>
In-Reply-To: <79e03975-a4d4-41ed-8ea9-b561e98b9bcb@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: ZR1PEPF0000E6AD:EE_|AM0PR10MB3729:EE_
X-MS-Office365-Filtering-Correlation-Id: 64118b21-4da9-4176-4cc2-08df5616f275
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|36860700016|1800799024|23010399003|11063799006|56012099006|4143699003|261009223027099003|3023799007|18002099003|22082099003|261102123227099003|10067099003|261021123027099003|261021121427099003|41080700001;
X-Microsoft-Antispam-Message-Info: gunU7IsIwqSiHCaIDUro1eeCFSRfUo4FnvGOvGfjmx4qyhGl/G4UTnYuhH1RlfTsGiGT58zxJH3TzzxkGF8LB1REg940AmAWcz7XOtG9kkvcmWIVZNbviCFTB4xqqR42UqbUMFmQpH31m7SKRQH0gOCC7vJf62Aq/YY6In/SLJgahhJdox+oXp3AIouFUbgpQz/msIn/XeYHW5xEWbAGKPzqU+/h4U3oQQEs4c6bMKujjF3FrW5c9ZeNupSHhqKPcd1utkOUW4V9FaoUT3bMKabqe6TxjCMX7Ly4BuGOlVoTyMKjGjqoElG/WroPVRkcmViSKK2XYjhemp7ymK6oEQUmTpb4ab0Ar0walX/z/qwO2TO//hzTYzD6QjzaqfSWDpL/SDCU6rW+MCzbBaVDHn8/vOedKEMEvlAXG0IqHmXP0TzJzIK3c7xdO7+qhvuui8Ygx5KzAlggrdFZXl/U+t1JxChFov0mxWSBlNq1p4aNtRu13bH3s8Mu3t2iXFEnCh6XnSnF+W+sfLWPdsRVlewHchLWJs56n6dkkHUrFO077/UfR6GHyxVEuVp+DN1ATLj3Kc0bxBqn6SuTJ7YhMWqBI7b1kAgJtakVbZGUrUoo2laXI/Zq9B1H424k40WuYJ3SypNfIHQgyjS8+ZkcQM3aJxuXvTn06uY2b/MgGrR2zvAu/8GEK17FInKgIujQDnxK6ITbUWGMleFXrIeJ9LR9DBUJQvzZcrlM42Pnn6MhF+Np0ilYYY+Hd8PjW+zvw085fsoc23v3x/Qq8p/OMQ==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(36860700016)(1800799024)(23010399003)(11063799006)(56012099006)(4143699003)(261009223027099003)(3023799007)(18002099003)(22082099003)(261102123227099003)(10067099003)(261021123027099003)(261021121427099003)(41080700001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: ahVLBUombQ15sI+QydYc4NCRFFnhWOQinDTQ8KVugnXXnWirl/g2dNNkhlk7HTHPfSMwrPNLfwYTElkqdpR8W05ysPCiDKN8OctT2w0wOK9JBxVg7KOgh+PUGFDlzEpU84kmbdVqQ4/ZGQYsjwnSPI415LXgFCi34pYvP7rSW/CC5KhCD1XSYC7+OEbNpQpGFL/dtWJVpKjrjSt7L/hAmA/1Ql38PbZ02mnjLJ14C66aU2kLF/EY65Me9A55LYPfQBSauPlub3Jzh6VDQowKHg8nkt6Sgc8NqGcNzHJQ5FCWlTPuiOpFssVaeAbXf8DMgR/WrAJdT5A4F0XwLW9+bNutIMQPhzfQ9sPp4rteexNdystnWv94MkWsIOqfXls0CtMEJ7vWu71epGdhIEUXbCUVi/MY3FyeUMRoUCMXOlhNZI7sxl1/ATv+JDZO5l24
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 17:07:46.6636 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 64118b21-4da9-4176-4cc2-08df5616f275
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: ZR1PEPF0000E6AD.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0PR10MB3729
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



On 11/6/26 19:10, Patrick DELAUNAY wrote:
> Hi,
> 
> On 11/6/26 12:18, Patrice Chotard wrote:
>> From: Antonio Borneo <antonio.borneo@foss.st.com>
>>
>> Devices in the stm32mp2xx family include an I/O synchronization
>> block on each pin that is used to fine tune and improve the I/O
>> timing margins of high speed synchronous interfaces.
>> It can be configured to provide independently for each pin:
>> - skew rate on input direction or latch delay on output direction;
>> - inversion of clock signals or re-sampling of data signals.
>>
>> Add support for the generic properties:
>> - skew-delay-input-ps;
>> - skew-delay-output-ps.
>>
>> Add support for the property 'st,io-sync' to configure clock
>> inversion or data re-sampling mode.
>>
>> Enable it for the stm32mp257 pinctrl driver.
>>
>> Co-developed-by: Valentin Caron <valentin.caron@foss.st.com>
>> Signed-off-by: Valentin Caron <valentin.caron@foss.st.com>
>> Co-developed-by: Fabien Dessenne <fabien.dessenne@foss.st.com>
>> Signed-off-by: Fabien Dessenne <fabien.dessenne@foss.st.com>
>> Signed-off-by: Antonio Borneo <antonio.borneo@foss.st.com>
>> Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
>> ---
>>   drivers/gpio/stm32_gpio_priv.h  |  58 +++++++++++++++++--
>>   drivers/pinctrl/pinctrl_stm32.c | 120 +++++++++++++++++++++++++++++++++++-----
>>   2 files changed, 158 insertions(+), 20 deletions(-)
>>
> 
> Reviewed-by: Patrick Delaunay <patrick.delaunay@foss.st.com>
> 
> Thanks
> Patrick
Applied to u-boot-stm32/next

Thanks
Patrice
