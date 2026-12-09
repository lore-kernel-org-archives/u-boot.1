Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD865606A31D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 17:10:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Pr/u1f32;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=jtuhJQ8O
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id BB72160A8F;
	Wed,  9 Dec 2026 17:10:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hLx_gYkAE_-a; Wed,  9 Dec 2026 17:10:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 06CEB60A9C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796836230;
	b=J5Wuf/pE0L+m1Kb4c5xyRIsTEf3lXOL6Zocz7RPzY/S73ZbedAKepZksjGpmXJPhPpxx
	 HO6joAFsAJiGs2M6kCMVr5gkj/aElYwUo0HcCD8tS8r0luR8MnSS0WKblUZrlrF4sMU4C
	 c5BSb8o4iaoXzPbXbmpAWn/YE+RyogBPnQzPlPZoZX5KLhL7PGNO+U4C/ORHZ/CLgqNs0
	 MFMsK8Hy0UiLi1zxKsmd7NDRUdf2jwFYvk/oABzcxuIgONZY8/3WPV4tGPG3VHpDtGjQN
	 wr/9MdRK/IKfs885iiH/zXUN7RzwNGMfCoyh7m0tE+Y69Rkv9OOt8CtHNQcPlGpvzCA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796836230;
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
	bh=fxMjWM2PcpjQL1btlnrRaEQkLoRb/NCyGVvw44/PMRo=;
	b=eefMN+nefC5XkLGb9FspahmFNRkYGfwasqSOcxUjsDHn5XFCqOfEWF2sC2J+FhpcmW34
	 zCESv0rQkOPrA1SYn1euGSa3kLfYNTJYhsOoyumjFK3/DJbDlx9LKe3aU7fs+gFMIWrlf
	 OGSLQGeZY2V7tH4YI5/xBMUsGSGPqRnFVq69sl+EObzNn+W6bbA7UYZcUFAGc/c5ESum5
	 OWb/UW7mNvhwvWBX2IH1WzzM6XxuhqjEG+UUYVg/IVFTOou6lJjSruT3fuhOL0s3nBDgj
	 SfYxYWmEvEUpHvoh/G9m6JtWQJIExm0P1jKdj0mzLXyv7whnEX6+GMUwjg79lxCe1ew==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=jtuhJQ8O;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796836230;
	bh=fxMjWM2PcpjQL1btlnrRaEQkLoRb/NCyGVvw44/PMRo=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Pr/u1f32+EQYPK/UOsLqhgcTqgmooq6VH9xzxsgqDhivoevr2gvmQYIx44ly3yyYX
	 f5XSsePfNJSsKNTjnkL/6u9zfFeU4MhuctFsIajPlnUob2YzYYuG0qGHhfFCy118uH
	 GnAhYHCzczEJw1pXjhG34d2HIvZ9MZzX4xO5osDqoNxrS97cvoFjtCwovn9HGg2UwE
	 AZh1meA0kTeX1iiHWlTL4LgEPbK1FGL09pxRhEXypKyDfiJ8rxAZgrrTNQiTtBmWaG
	 uNQH9L7DMvrzT2K9C2M2Hv9T1fF4GlGDED2uAMI8E0oVkmUj9HI2oU0t6PhmIc+ZsP
	 hwGG6CFPg+4Kg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 06CEB60A9C;
	Wed,  9 Dec 2026 17:10:30 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id C2F029E2
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 17:10:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B51FC60A9C
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 17:10:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6lT8qFKiOhaF for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 17:10:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0C0D860A8F
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::3;
 helo=du2pr03cu002.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=jtuhJQ8O
Received: from DU2PR03CU002.outbound.protection.outlook.com
 (mail-northeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::3])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0C0D860A8F
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 17:10:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fxMjWM2PcpjQL1btlnrRaEQkLoRb/NCyGVvw44/PMRo=;
 b=jtuhJQ8O4y5C7GD/EigwO3irHP/3wauMjB86p0b9Uh1XrlkWYhaUnzTsHYP2nh0y+5oisnGlwkG7Gj673x+Qz64Z8GRlIK9No1Z8XVuMZx9muv6bGplIAzIxx9ye8gVE9QQsxBeP3FPhVCGgQVYlwYMqaTGovK9NWE1bNw78ejAG2LVD+QCVJuUFULxf6RE+ebTaB5aPli/pFrCHZtiJ5I1xCuDKWDvamxJQH2ZSC9TTFRPRyciwhCWtFMK0yOfxm8e3//fGUweuqqqqScP6zKpUhWnQoY/0Sn2LDyFmJw0j4G3tdhgdAJ47/+7QogGZg66Ch64fVSd6vURcy9LgQQ==
Received: from PR1P264CA0102.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:2cf::14)
 by AM9PR10MB4024.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:1f6::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 17:10:22 +0000
Received: from ZR1PEPF0000E6AF.eurprd05.prod.outlook.com
 (2603:10a6:102:2cf:cafe::2) by PR1P264CA0102.outlook.office365.com
 (2603:10a6:102:2cf::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 17:10:22 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 ZR1PEPF0000E6AF.mail.protection.outlook.com (10.167.241.86) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 17:10:22 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 18:10:47 +0100
Received: from [10.48.87.93] (10.48.87.93) by STKDAG1NODE1.st.com
 (10.75.128.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 18:09:23 +0100
Message-ID: <a65a58b4-061f-417f-8c57-0a3f1f4d96be@foss.st.com>
Date: Wed, 9 Dec 2026 18:09:22 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 4/5] gpio: stm32_gpio: support RIF semaphore handling
To: Patrick DELAUNAY <patrick.delaunay@foss.st.com>,
 <uboot-stm32@st-md-mailman.stormreply.com>, <u-boot@lists.u-boot-project.org>
CC: Tom Rini <trini@konsulko.com>, Antonio Borneo
 <antonio.borneo@foss.st.com>, Fabien Dessenne <fabien.dessenne@foss.st.com>,
 Mehmet Fide <mehmet.fide@screeningeagle.com>, Vincent Jardin
 <vjardin@free.fr>, Pranav Sanwal <pranav.sanwal@amd.com>, Simon Glass
 <sjg@chromium.org>, Marek Vasut <marek.vasut+renesas@mailbox.org>
References: <20261106-upstream_pinctrl_update-v1-0-4f3d4f6e97fc@foss.st.com>
 <20261106-upstream_pinctrl_update-v1-4-4f3d4f6e97fc@foss.st.com>
 <67b90dca-e244-461c-9d1e-3dbd093c83da@foss.st.com>
Content-Language: en-US
From: Patrice CHOTARD <patrice.chotard@foss.st.com>
In-Reply-To: <67b90dca-e244-461c-9d1e-3dbd093c83da@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: ZR1PEPF0000E6AF:EE_|AM9PR10MB4024:EE_
X-MS-Office365-Filtering-Correlation-Id: af788b65-2f59-4d54-aa68-08df56174f5c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|10067099003|261102123227099003|56012099006|261022075727099003|261021123027099003|261021121427099003|261009223027099003|11063799006|6133799003|18002099003|4143699003|22082099003|41080700001;
X-Microsoft-Antispam-Message-Info: QVEjIUXcS+BYTKA3hP7rDsmhHEmAQfgu2Sieg6an84JR6BOfpRcOSf1DY8j5fA3dpn27WlbyCOWHn7qnEs4TcY0j5fGMpqGvnOaPKaEcl/FKvz4HygrUwyNiczBvIKWKhHltxLx8QE6ng/DGfZ1gjl4msdxHORVF7oCEe0YC/llvfC7ebbbnfg6FKPyiTic4xYG5S0L1oY+rJFK+/z1XohawzleMUiIWF1yG4mvu+e2OMy6lSCzAfrPgv0ZK6MVUKyM+FXGxh7Z5SA9l0CS+96sKMu0o5ey16mDhN9yjED46AQrgHu9nfzW/H+6tED7IonhZy1FShHNO6c2mb0zR/KtsA5KZ7pPmIuj+c49O0JFX7LnCAE1AHWfeFprxh0VcY0+BybISZwX/yrlIiCunSh5K+cirT2p7l3NPHtTEW4v+r0kgQiQl6zIy6d4aueytkLLA3Hig9mn7V28xuIVei3A/i6ggOsFHs/h+ThTRUMaG/JvCNeV108GYVZiVOJOvaJIvjBOHHZuzYf2lRq0UWRY65NPwPOGU2zbuP8Lpw3BCTk1lsjvozc3nxT33Ea3M627qKilkw6QZWFB6GjAgNfN75hXN5zv0RnBGv9I9ibwVnTso1y6aDaVxZW2bhX/38CeP3vPOKelXuHQBP7KNgFyvC3TQApYS10d7yE6GUnzLBojSZM79MueDHpuGKb8RpyJPdKhnktbWdoLB2X0fVlEm/PaHLcgAMVrg0DnFhl/BHkzYTCJjxHMHjSlzFxyjzcxTll2IBrykcbGMtba+VQ==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(10067099003)(261102123227099003)(56012099006)(261022075727099003)(261021123027099003)(261021121427099003)(261009223027099003)(11063799006)(6133799003)(18002099003)(4143699003)(22082099003)(41080700001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: XNzokZkEh4cvwHnUbvtJBMNehY8dhjqgLF4+OhdQ7K6tgIYHN3x3vY+fDdec0rpnQgTGZqtVCW7zsXvJHuwV6k4wWPxm/yiGIOjns/Lzn41T+MC6oJN6I27xgyj/Db9gXbV4xysDdH9T/7c0SONWMTiY0DkjiweHspDWo1OB2gJYTAa6uwV/Nk6ukigsj3rmQHKNeCc9x6B0YFM5kD6gs39hY1XQWSTZbJvTfKylsTv+n9UUqafYSnKTV9G6+Frxzqh3s4walqWMSbLlfPF9VCmXRt9uTNUHKGZDXVJuks0j8tz8H3WDASL2IASsgwvxlyTTXrpn6OTAVjXCDsubPPdSnlR4ePEHHxJJbCt+oDhj7v7FGuQTtrqQRkGjvqy0ZN5+wzgKn/eMKhhG9qI1zGLZciKj/435514fMbam0ywrliikcaFqom3xR4L8IoMy
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 17:10:22.4947 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: af788b65-2f59-4d54-aa68-08df56174f5c
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: ZR1PEPF0000E6AF.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR10MB4024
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



On 11/6/26 19:29, Patrick DELAUNAY wrote:
> Hi,
> 
> On 11/6/26 12:18, Patrice Chotard wrote:
>> From: Antonio Borneo <antonio.borneo@foss.st.com>
>>
>> GPIO is a RIF-aware IP, meaning it has to handle its RIF configuration
>> by its own. This patch adds RIF semaphore handling when initializing
>> GPIO valid mask in stm32_gpio_rif_valid().
>>
>> Signed-off-by: Antonio Borneo <antonio.borneo@foss.st.com>
>> Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
>> ---
>>   drivers/gpio/stm32_gpio.c       | 61 +++++++++++++++++++++++++++++++++++++++++
>>   drivers/gpio/stm32_gpio_priv.h  |  7 +++++
>>   drivers/pinctrl/pinctrl_stm32.c | 11 ++++++++
>>   3 files changed, 79 insertions(+)
>>
> 
> 
> Reviewed-by: Patrick Delaunay <patrick.delaunay@foss.st.com>
> 
> Thanks
> Patrick

Applied to u-boot-stm32/next

Thanks
Patrice
