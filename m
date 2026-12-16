Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3487C606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 07:43:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=s5TfqMml;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=OoWRPZle
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D9FD040301;
	Wed, 16 Dec 2026 07:43:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Fp_i-mA7lzGY; Wed, 16 Dec 2026 07:43:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A2D2440386
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797406989;
	b=cvE/YpqSBJ12oydC0GIKXAHa/4nVDa77GMZN1yrJ0l9DWt7AmIopSP/PDPPOaDitlpU2
	 p0oLW36QVSqcIoS+7BeDFbil74LPsnCHN98ZobE7+j7KbR/ZSitKZHivGVGX/MUUQMWYl
	 li5FnpiF7DK+6+UgvCgwjLEMC6GlxVQxM27OufCsRrWKW+nOJ8as5RyQ3XMw77VSt9HoX
	 PlQbob8reKirckgzjuNhxVo9dZIIDIraJYT04zrz9ZiYdipEfROFTkEz9OFqnI745HX1m
	 PtfyK4eLF7mTnMI0UgfksoECs6v7Ie8x0mtCUsbjblUXGS8qSMQpJYUXtgHxn7CceIA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797406989;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Content-Language:From:Subject:To:CC:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy:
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
	bh=giFLYdf0LAfxFWD3RL1nxCWFqldZtolQairMW0aLIe4=;
	b=KK3DzRfi4h0/Z5Jn8Rukty7l36hPZHzbGPhgZRlg7oUw7qHH+JvkzePv6nJAPFWT4VJ6
	 Ln338wAISrg+EyeH6IV6GgoEEJ9kL+wLbG5LtTDsMZTWCo0EQBxHzWlLB4FsIkykGVx6a
	 /fKoaUo4mN8/7n0LD55HK7p8ho8R2nFGVo1x6Wxp4CdsNfxPg0J8q1oveRsPm7FyTBxJz
	 d1hHICR52RGImsG+sGhT0PgdUQm8WfsyMp6q1fAELeeTFzE7c/Zj7dxVW/aBWAadw+Pre
	 OzOwVH/75ER8KE3AkbFwBOKLsVfH/YTECxpyoGXC0GPLLrpzK3ixHHmh88uifmy6bVA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797406989;
	bh=giFLYdf0LAfxFWD3RL1nxCWFqldZtolQairMW0aLIe4=;
	h=Date:From:Subject:To:CC:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=s5TfqMmlS+cCmw72dutfLgr8o+iig/MIVLKgemX7L2QHSPZsjCFElHBBI6FXhzeyh
	 FXf8ccnM+rHrZCpICzTN3gwoVITLnNnlcI6zIcMr9ibVZSEFjMTSsjx/jybVjdPUhX
	 b9lmsTMeIhp980DHjsDCCB5CdOBDlNeWkf8bW+r46xriEh3KLml0zF/UYX3AZzwNFG
	 biF5o1xgdFqbQPhfTvL+WHEIwPeUqkuL/nXqU+ugw6iA5St1aBqTt/UwNG/duG6t4r
	 rPVA5wHN/Kw95wWles8FhacANxf7ydA7X6UZOum8wUw/4NxiQmguGugA7xnMKEPgUP
	 uuxJ7vJXWq/gg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A2D2440386;
	Wed, 16 Dec 2026 07:43:09 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 2B68B4AB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 07:43:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 110A66080F
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 07:43:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id V57KgjjG1fHa for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 07:43:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CD6C760663
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::3;
 helo=as8pr04cu009.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=OoWRPZle
Received: from AS8PR04CU009.outbound.protection.outlook.com
 (mail-westeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::3])
 by smtp3.osuosl.org (Postfix) with ESMTPS id CD6C760663
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 07:43:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=giFLYdf0LAfxFWD3RL1nxCWFqldZtolQairMW0aLIe4=;
 b=OoWRPZleLted1pt4RWETcZ3Ksia4nxs4rKbRLkTLl30eSZlfeGW27/yqD9gnPEsWGLQlBEIPbjGj/nPbkfntXyN8GZ0uWyRtcU03VFA47pOnhCcJ1TUsf/JPCHroXflvtqdcqi0sQRRbuaNBSXs5pZ+U0kHsxI0x4D9MCoabzf5RvbCLM4bM4u2JmofzkaeJnpQ7x5aWNbtbn+z3VU5Ocjio7ZoYdGh4vo1JM7f7/h27sqXmJdILh7n7+18GspTuUfSVYmjBnn1n/Hk1TGaUeUdvJnn7H/EYXmvr+DrKWHSeakFacSEOMWMie+feOc3RkQvoSo1U0NUOBJlq1Ix80Q==
Received: from DU2PR04CA0344.eurprd04.prod.outlook.com (2603:10a6:10:2b4::17)
 by GV2PR10MB6407.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:bd::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 07:42:52 +0000
Received: from DU2PEPF00028D03.eurprd03.prod.outlook.com
 (2603:10a6:10:2b4:cafe::8b) by DU2PR04CA0344.outlook.office365.com
 (2603:10a6:10:2b4::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 07:42:49 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 DU2PEPF00028D03.mail.protection.outlook.com (10.167.242.187) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 16 Dec 2026 07:42:49 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 16 Dec
 2026 08:44:07 +0100
Received: from [10.48.87.93] (10.48.87.93) by STKDAG1NODE1.st.com
 (10.75.128.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 16 Dec
 2026 08:42:43 +0100
Message-ID: <8e1a9f41-533d-4bf6-8988-c6ddfb69389d@foss.st.com>
Date: Wed, 16 Dec 2026 08:42:43 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
From: Patrice CHOTARD <patrice.chotard@foss.st.com>
Subject: [PULL] Pull request for u-boot next / v2027.04 = u-boot-stm32-20261215
To: Tom Rini <trini@konsulko.com>, "u-boot@lists.u-boot-project.org"
 <u-boot@lists.u-boot-project.org>
CC: Patrick DELAUNAY <patrick.delaunay@foss.st.com>, Antonio Borneo
 <antonio.borneo@foss.st.com>, Dario Binacchi
 <dario.binacchi@amarulasolutions.com>, Fabien Dessenne
 <fabien.dessenne@foss.st.com>, Gabriel FERNANDEZ
 <gabriel.fernandez@foss.st.com>, =?UTF-8?B?TWF4aW1lIE3DqXLDqQ==?=
 <maxime.mere@foss.st.com>, Michel JAOUEN <michel.jaouen@st.com>, "Nicolas Le
 Bayon" <nicolas.le.bayon@st.com>, Patrice Chotard
 <patrice.chotard@foss.st.com>, Thomas Bourgoin <thomas.bourgoin@foss.st.com>, 
 Valentin Caron <valentin.caron@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DU2PEPF00028D03:EE_|GV2PR10MB6407:EE_
X-MS-Office365-Filtering-Correlation-Id: 7634d5de-36db-43dd-4d5a-08df5b482ee0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|18002099003|10067099003|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261022075727099003|261021121427099003|261021135927099003|261021123027099003|261102123227099003|261009223027099003|261009221727099003|261009220027099003|261009223327099003|261009221227099003|6133799003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: TiH2IXKEjhQiuFs3QpktfPFHoANc/XhvhvmvSNn62hwTQN6Al4e40nrBT1mFn8yIfFZPV5Cxx9/jr2rlzImNyipzd7Nc0ZUxSNlZtn5gjzyQrlxT/U04I7YZMFGFkfHMDs/KGR6DTddIY/bUh8jiCyWlsrGU9dpmNUM2utuZAtjI4yUvw/bOA7I9rewyISm4T8+cqJdRbqZrJz0QiY0gUqa5IS7QI6TavAUQW5AhG6o0tLz8KVqF5c+fz62713Ss7axshjMOGycsPup48f2JuWLWdaeq028Y2XafzY0DH8XSk51Cy8CrUAaH4khb5xe5llQzwXTfzbJpP4UEEEJquDr0OWD5dILWiHUkiUPYGcDq8eFdSoHifTUAessTI8pkJo4FGhWKPRfpD2NL8rTV1sdOD7h6YKUM19kaGpunDjAnioKD8EdYD3Kqy0UF+/IvjHn9S4BdtJ7VUIsT8nHjpjhbzPpHZ+Oo9BhbObyXrf3CC/022Jbxlwl9Lxsk9uEWbbz9+6Oh2+7miMZHk++g0HlGak3WVg55KhsYli3/LyxiyNq9wPFZ0fH0vmZIXP+3hK2gxlyqDuwyl1/59sGPZbYxNG0DEZBwmUmm98grh3SbMbrgj+46/IvlFJGyS6A2er9gsjGwNpK8Pd1inLufKSyNolMnRIF1NyZpesNajSE=
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(18002099003)(10067099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021135927099003)(261021123027099003)(261102123227099003)(261009223027099003)(261009221727099003)(261009220027099003)(261009223327099003)(261009221227099003)(6133799003)(11063799006)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: +gLMTYA60eQM5sRTnI0+OKhl6pTT2v1JzXg7CldI1b6FvtwwtO8q3qPmPh464Y2SUEye3gF89QndvyW035iWxfmn3UCeW44zCHA5WHNLVGzjXqTAs/w9urek90UkXGf5gttDyZ11gv2HmyxgoUuX21WHn6PEJ8ca7AncXcTCvw7adz6FU6BIOy2U9aZ7B31L7RPfU6lHBN003YVKjJfQ8NakveLK/kc87KXuDaTPflsaQEJDmA0/EirjXu2Mwmb5chrZH2B0n6tgGLrl3UnknwqB/8Hr20UDT1/0+dv7PGC/RDTkmFpp+SOEIzkkHHl0KkzHtvn8MbCZajHE6DeM1kaTxPCZitgAYztXXVYUGAZlxxL9/OPSEt8rkvflZMXs5MlAK0OF3nr04LukzweGE9s5ox6EBCVmFTweHxQsmjQ/ZtjKLKmI0L6s35b47qUi
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 07:42:49.1024 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7634d5de-36db-43dd-4d5a-08df5b482ee0
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DU2PEPF00028D03.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR10MB6407
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-22.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tom

Please pull the STM32 related fixes for u-boot/main, v2027.04: u-boot-20261215

CI status: https://ghttps://git.u-boot-project.org/u-boot/custodians/u-boot-stm/-/pipelines/2463

Thanks


The following changes since commit 673981ba9307e7b48ff1ee7882535c1cc86cf49a:

  Merge tag 'v2027.01-rc4' into next (2026-12-12 13:58:35 -0600)

are available in the Git repository at:

  https://git.u-boot-project.org/u-boot/custodians/u-boot-stm.git tags/u-boot-stm32-20261215

for you to fetch changes up to 712d0bbff4b2207016df51e061209bb59ebbf5e1:

  board: engicam: stm32mp2: enable simple framebuffer for the splash screen (2026-12-15 17:14:42 +0100)

----------------------------------------------------------------
- Add Engicam MicroGEA-STM32MP257D-RMM board support
- stm32-ipcc: driver update and fixes
- clk: scmi: do not register clock without a name
- clk: clk-uclass: check parent device UCLASS_CLK before retrieving clock pointer
- clk: stm32: update and fixes :
   - Replace dev_err() message in clk_stm32_resolve_clk_name()
   - Remove PCIE bus clock from the clock configuration
   - Remove FLEXGEN_28 which is reserved
- rtc: stm32: Add stm32mp2x SoC family support
- configs: stm32: enable SYSCON for STM32 MCUs
- rng: stm32: Fixes and new SoC support
- stm32: PINCTRL and GPIO update (IO synchronisation, support RIF semaphore
  handling, add GPIOF_PROTECTED flag test)
- Enable display of the STM32MP257F-EV1
- fastboot: improve the oem format command
- update watchdog on stm32mp1

----------------------------------------------------------------
Antonio Borneo (5):
      ARM: dts: stm32: set noautostart to iwdg2 in stm32mp157a-dk1-u-boot
      ARM: dts: stm32: set noautostart to iwdg2 in stm32mp157c-ed1-u-boot
      pinctrl: stm32: Support I/O synchronization parameters
      gpio: stm32_gpio: support RIF semaphore handling
      gpio: stm32_gpio: release RIF semaphores before OS boot

Dario Binacchi (31):
      configs: stm32mp25: enable the LVDS panel of the STM32MP257F-EV1
      board: stm32mp25: add splash screen with stmicroelectronics logo
      dt-bindings: arm: stm32: support Engicam MicroGEA-STM32MP257D-RMM board
      arm64: dts: st: add power-domains to sdmmc1 on stm32mp231
      arm64: dts: st: add power-domains to sdmmc1 on stm32mp251
      arm64: dts: st: add SDMMC2 support on stm32mp25
      arm64: dts: st: add CAN1 support on stm32mp25
      arm64: dts: st: add i2c1 pins for stm32mp25
      arm64: dts: st: add ltdc pins for stm32mp25
      arm64: dts: st: add can1 pins for stm32mp25
      arm64: dts: st: add pwm2/pwm4 pins for stm32mp25
      arm64: dts: st: add sai1 pins for stm32mp25
      arm64: dts: st: add sdmmc2 pins for stm32mp25
      arm64: dts: st: add spi1 pins for stm32mp25
      arm64: dts: st: add usart1 pins for stm32mp25
      arm64: dts: st: support Engicam MicroGEA-STM32MP257 SoM
      arm64: dts: st: support Engicam MicroGEA-STM32MP257D-RMM board
      arm64: dts: st: move Engicam MicroGEA-STM32MP257D-RMM display to an overlay
      arm64: dts: st: add Engicam MicroGEA-STM32MP257D-RMM LVDS display overlay
      arm: stm32mp: stm32mp2: move boot device environment helpers to SoC code
      splash: make splash_video_logo_load() available to boards
      arm: stm32mp: move FWU multi-bank support to SoC code
      configs: stm32mp25: move FWU A/B boot environment to common settings
      video: simple_panel: add Ampire AM-1280800W8TZQW-T00H panel
      video: stm32: ltdc: select the pixel clock source on STM32MP25
      boot: extension: allow longer overlay file names
      dts: support applying DT overlays to the control DT with OF_UPSTREAM
      board: engicam: stm32mp2: add MicroGEA-STM32MP257D-RMM board
      board: engicam: stm32mp2: add splash screen
      board: engicam: stm32mp2: support FWU A/B bank bootup
      board: engicam: stm32mp2: enable simple framebuffer for the splash screen

Fabien Dessenne (2):
      gpio: stm32_gpio: flag secured pin as protected
      dm: gpio: Add GPIOF_PROTECTED flag test

Gabriel FERNANDEZ (1):
      clk: clk-uclass: check parent device UCLASS_CLK before retrieving clock pointer

Gatien Chevallier (4):
      rng: stm32: update STM32MP15 max RNG clock frequency
      rng: stm32: add STM32MP25 support
      configs: stm32mp25: activate CONFIG_RNG_STM32
      clk: stm32mp25: remove PCIE bus clock from the clock configuration

Maxime Méré (1):
      rng: stm32: update default RNG configuration for STM32MP25

Michel JAOUEN (2):
      mailbox: stm32-ipcc: support ipcc probe without clock
      mailbox: stm32-ipcc: fix binding issue

Nicolas Le Bayon (2):
      rng: stm32: fix RNG_CR_CONFIG1/3 definitions
      rng: stm32: add STM32MP21 support

Patrice Chotard (20):
      pinctrl: stm32: depend on STM32_GPIO
      pinctrl: stm32: Isolate IO sync code
      gpio: stm32: Isolate RIF related code
      configs: stm32mp23: activate CONFIG_RNG_STM32
      configs: stm32mp21: activate CONFIG_RNG_STM32
      configs: stm32: enable SYSCON for stm32f469-disco
      configs: stm32: enable SYSCON for stm32f769-disco
      configs: stm32: enable SYSCON for stm32f769-disco_spl
      configs: stm32: enable SYSCON for stm32f746-disco
      configs: stm32: enable SYSCON for stm32f746-disco_spl
      configs: stm32: enable SYSCON for stm32746g-eval
      configs: stm32: enable SYSCON for stm32746g-eval_spl
      configs: stm32: resync stm32746g-eval_spl_defconfig
      configs: stm32: resync stm32f746-disco_spl_defconfig
      configs: stm32: resync stm32f769-disco_spl_defconfig
      configs: stm32mp21: enable RTC related flags
      configs: stm32mp23: enable RTC related flags
      configs: stm32mp25: enable RTC related flags
      clk: stm32: Replace dev_err() message in clk_stm32_resolve_clk_name()
      clk: stm32mp21: Remove FLEXGEN_28 which is reserved

Patrick Delaunay (2):
      fastboot: improve the oem format command
      mailbox: stm32-ipcc: add stm32_ipcc_of_xlate

Thomas Bourgoin (1):
      clk: stm32mp1: add support for IWDG1

Valentin Caron (2):
      rtc: stm32: add STM32MP25 support
      clk: scmi: do not register clock without a name

 arch/arm/dts/stm32mp157a-dk1-u-boot.dtsi                                                      |   4 ++
 arch/arm/dts/stm32mp157c-ed1-u-boot.dtsi                                                      |   4 ++
 arch/arm/dts/stm32mp257d-engicam-microgea-rmm-u-boot.dtsi                                     |  38 +++++++++++++++
 arch/arm/mach-stm32mp/Kconfig.25x                                                             |  17 +++++++
 arch/arm/mach-stm32mp/Makefile                                                                |   1 +
 board/st/common/stm32mp_fwu.c => arch/arm/mach-stm32mp/fwu.c                                  |   0
 arch/arm/mach-stm32mp/stm32mp2/Makefile                                                       |   1 +
 arch/arm/mach-stm32mp/stm32mp2/env.c                                                          |  82 ++++++++++++++++++++++++++++++++
 arch/sandbox/include/asm/gpio.h                                                               |   3 +-
 board/engicam/stm32mp2/Kconfig                                                                |  12 +++++
 board/engicam/stm32mp2/MAINTAINERS                                                            |   7 +++
 board/engicam/stm32mp2/Makefile                                                               |   7 +++
 board/engicam/stm32mp2/microgea-stm32mp2.env                                                  |  13 ++++++
 board/engicam/stm32mp2/stm32mp2.c                                                             | 340 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
 board/st/common/Makefile                                                                      |   1 -
 board/st/stm32mp2/stm32mp2.c                                                                  |  71 +---------------------------
 common/splash.c                                                                               |   4 +-
 configs/stm32746g-eval_defconfig                                                              |   1 +
 configs/stm32746g-eval_spl_defconfig                                                          |   3 +-
 configs/stm32f469-discovery_defconfig                                                         |   1 +
 configs/stm32f746-disco_defconfig                                                             |   1 +
 configs/stm32f746-disco_spl_defconfig                                                         |   3 +-
 configs/stm32f769-disco_defconfig                                                             |   1 +
 configs/stm32f769-disco_spl_defconfig                                                         |   3 +-
 configs/stm32mp21_defconfig                                                                   |   4 ++
 configs/stm32mp23_defconfig                                                                   |   4 ++
 configs/stm32mp25-microgea-rmm_defconfig                                                      | 129 ++++++++++++++++++++++++++++++++++++++++++++++++++
 configs/stm32mp25_defconfig                                                                   |  14 ++++++
 drivers/clk/clk-uclass.c                                                                      |   4 ++
 drivers/clk/clk_scmi.c                                                                        |   8 ++++
 drivers/clk/stm32/clk-stm32-core.c                                                            |   4 +-
 drivers/clk/stm32/clk-stm32mp1.c                                                              |   1 +
 drivers/clk/stm32/clk-stm32mp21.c                                                             |   1 -
 drivers/clk/stm32/clk-stm32mp25.c                                                             |   3 --
 drivers/fastboot/fb_command.c                                                                 |   7 ++-
 drivers/gpio/gpio-uclass.c                                                                    |   1 +
 drivers/gpio/sandbox.c                                                                        |  16 +++++--
 drivers/gpio/stm32_gpio.c                                                                     | 134 +++++++++++++++++++++++++++++++++++++++++++++++++++-
 drivers/gpio/stm32_gpio_priv.h                                                                |  65 ++++++++++++++++++++++++--
 drivers/mailbox/stm32-ipcc.c                                                                  |  44 ++++++++++++++---
 drivers/pinctrl/Kconfig                                                                       |   2 +-
 drivers/pinctrl/pinctrl_stm32.c                                                               | 143 ++++++++++++++++++++++++++++++++++++++++++++++++++------
 drivers/rng/stm32_rng.c                                                                       |  88 +++++++++++++++++++++++++++-------
 drivers/rtc/stm32_rtc.c                                                                       |  56 +++++++++++++++++++++-
 drivers/video/simple_panel.c                                                                  |  19 ++++++++
 drivers/video/stm32/stm32_ltdc.c                                                              |  52 +++++++++++++++++++++
 dts/Kconfig                                                                                   |  10 ++++
 dts/Makefile                                                                                  |   2 +
 dts/upstream/Bindings/arm/stm32/stm32.yaml                                                    |   7 +++
 dts/upstream/src/arm64/st/stm32mp231.dtsi                                                     |   1 +
 dts/upstream/src/arm64/st/stm32mp25-pinctrl.dtsi                                              | 328 +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
 dts/upstream/src/arm64/st/stm32mp251.dtsi                                                     |  17 +++++++
 dts/upstream/src/arm64/st/stm32mp253.dtsi                                                     |  16 +++++++
 dts/upstream/src/arm64/st/stm32mp257-engicam-microgea.dtsi                                    |  63 +++++++++++++++++++++++++
 dts/upstream/src/arm64/st/stm32mp257d-engicam-microgea-rmm-overlay-am-1280800w8tzqw-t00h.dtso |  67 ++++++++++++++++++++++++++
 dts/upstream/src/arm64/st/stm32mp257d-engicam-microgea-rmm-overlay-rk050hr345-ct106a.dtso     |  68 +++++++++++++++++++++++++++
 dts/upstream/src/arm64/st/stm32mp257d-engicam-microgea-rmm.dts                                | 275 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
 include/asm-generic/gpio.h                                                                    |   1 +
 include/configs/stm32mp25_common.h                                                            |  20 ++++++++
 include/configs/stm32mp25_st_common.h                                                         |  19 ++------
 include/extension_board.h                                                                     |   2 +-
 include/splash.h                                                                              |   9 ++++
 scripts/Makefile.dts                                                                          |   7 +++
 test/dm/gpio.c                                                                                |   5 ++
 tools/logos/stm32mp2.bmp                                                                      | Bin 0 -> 7802 bytes
 65 files changed, 2181 insertions(+), 153 deletions(-)
 create mode 100644 arch/arm/dts/stm32mp257d-engicam-microgea-rmm-u-boot.dtsi
 rename board/st/common/stm32mp_fwu.c => arch/arm/mach-stm32mp/fwu.c (100%)
 create mode 100644 arch/arm/mach-stm32mp/stm32mp2/env.c
 create mode 100644 board/engicam/stm32mp2/Kconfig
 create mode 100644 board/engicam/stm32mp2/MAINTAINERS
 create mode 100644 board/engicam/stm32mp2/Makefile
 create mode 100644 board/engicam/stm32mp2/microgea-stm32mp2.env
 create mode 100644 board/engicam/stm32mp2/stm32mp2.c
 create mode 100644 configs/stm32mp25-microgea-rmm_defconfig
 create mode 100644 dts/upstream/src/arm64/st/stm32mp257-engicam-microgea.dtsi
 create mode 100644 dts/upstream/src/arm64/st/stm32mp257d-engicam-microgea-rmm-overlay-am-1280800w8tzqw-t00h.dtso
 create mode 100644 dts/upstream/src/arm64/st/stm32mp257d-engicam-microgea-rmm-overlay-rk050hr345-ct106a.dtso
 create mode 100644 dts/upstream/src/arm64/st/stm32mp257d-engicam-microgea-rmm.dts
 create mode 100644 tools/logos/stm32mp2.bmp
