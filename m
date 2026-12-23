Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA99C606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 13:44:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=BCaL17pb;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=AA5+Dy5Z;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=AA5+Dy5Z
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 754B560B10;
	Wed, 23 Dec 2026 13:44:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KK3VCr3OGMQU; Wed, 23 Dec 2026 13:44:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3ED4160B20
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798033442;
	b=lhOZ7a6ajGDHpS5TvecXrxxv2zXsvlfmCVdhQcl2U9ssY4HrKqS5ekdrCo7pfl1WQTpJ
	 epO2SMWHsntVACdVmD9bxajj6lGpNYZws7Y9MePdr5XsWTKngDEmNTMNYfaADNyRlJNSN
	 SSgJoDUVBIzOnfNTYJOTz65g9K9neVdtly7KV29v/ZpiCBO4YSl+97fQBLR5eCmFKr7dV
	 9DL1HulJ1TIb5poXrCCDo1pW1UFEzRvAECCXc2XhPnGk5MveiVM0kEqD1yG1Pr53dYc1D
	 PuBbtsz99/iiXzhtAV1VOtpTIx2YC//Y1fOIWBQBFj3Q2b6OHww3HXgOxQRDboJ48Zg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798033442;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:DKIM-Signature:Authentication-Results-Original:
	 Received:Received:Message-ID:Date:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:x-checkrecipientrouted:
	 NoDisclaimer:X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam-Untrusted:
	 X-Microsoft-Antispam-Message-Info-Original:
	 X-Forefront-Antispam-Report-Untrusted:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-EOPAttributedMessage:
	 X-MS-Exchange-Transport-CrossTenantHeadersStripped:
	 X-MS-PublicTrafficType:X-MS-Office365-Filtering-Correlation-Id-Prvs:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=TbD67RPQGZ+yzkrUVyJkFsn7sTfOukjSWfM2K3RowSk=;
	b=E7YIX2XghyRI5nkSE6V0+0kshhuMx8P6NqMMRR7uwyozPlHaOcELUOVPipJ/lMXp3ZWO
	 f7dPIHMY6OM19PjaH+OpbAhsmhTkWBDIkojcHmhA1fdZ2qYPIvl2z3aqv9cEWmCkb8/oI
	 PZIcd7QQmN7l23h26XpM8kiMFOT6O+hbSyht3K1uRdG8OCpMDTouU5foVZoQAxNapptIr
	 NZCMpj7JIcRe6k42ekkSLGXoEuJtAGvVb+2+8O7bS6KuMWndjDGfNK4DdKiendYGt4RJM
	 6s+dYPbmdB7FN0t/O9mtv3of5mcW/ZpHH1ZpEhx8MMOpyQrfwKg9p1rVs03/za2Igpg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798033442;
	bh=TbD67RPQGZ+yzkrUVyJkFsn7sTfOukjSWfM2K3RowSk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BCaL17pbti20uAkdORY+qUvzpt2S0CAeYB0XC/slyOXvlNVHgiLDTyam3U1u4li7U
	 KFhP92yH8XRpPMB98yv5KCmKd7ahkGQFP7D0+GUtImFh+d8IvW1vPisj9vdQGUnUmP
	 JfwmV/c9HIq5s3nmKcK1NT4qtzQMtbDkmEcCDxq6SKNoFU9P2njh+bsuxqGn2Qr/Z3
	 Z+etZnI8axd+90XcK1UpLL453r12vqUZ3BDTJOuJ2/QBgnJguGtnk67IsX8R4ImplP
	 t7fyzH6GOffsa6xwVRMwPR02grSK54pKW7VXtRrsiB+xciOZ8gO6x0qICiG3KcHRjB
	 LL8l/94YWwUMQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3ED4160B20;
	Wed, 23 Dec 2026 13:44:02 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id E7A6B105
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 10:52:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D918380E0F
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 10:52:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wUf-Gy4Yon1S for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 10:52:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org EFF7080D50
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=2
 smtp.remote-ip="2a01:111:f403:c201::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::3;
 helo=as8pr04cu009.outbound.protection.outlook.com;
 envelope-from=harsimransingh.tungal@arm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=AA5+Dy5Z; 
 dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=AA5+Dy5Z
Received: from AS8PR04CU009.outbound.protection.outlook.com
 (mail-westeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::3])
 by smtp1.osuosl.org (Postfix) with ESMTPS id EFF7080D50
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 10:52:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TbD67RPQGZ+yzkrUVyJkFsn7sTfOukjSWfM2K3RowSk=;
 b=AA5+Dy5ZeFTr5zaiB6HaO7vHQaUn6Oa5V8Nji3FraCC2FBJOntttfkAQ7fJcQTnZWEVLqWqEX2fY38qfVAvySeE5JVBohAEVlsRfJ038GV3n3hVsYceWJx4lJSJldNQnT+g0vLf2TFRiDvZOHFJ46tbr3SX5OBm4f5GGfTRT/LY=
Received: from AS4P189CA0017.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:5db::7)
 by VI3PR08MB146469.eurprd08.prod.outlook.com (2603:10a6:800:375::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Wed, 23 Dec
 2026 10:52:12 +0000
Received: from CPH1EPF00000521.eurprd05.prod.outlook.com
 (2603:10a6:20b:5db:cafe::66) by AS4P189CA0017.outlook.office365.com
 (2603:10a6:20b:5db::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Wed,
 23 Dec 2026 10:52:12 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 CPH1EPF00000521.mail.protection.outlook.com (10.167.241.132) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12
 via Frontend Transport; Wed, 23 Dec 2026 10:52:11 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TbD67RPQGZ+yzkrUVyJkFsn7sTfOukjSWfM2K3RowSk=;
 b=AA5+Dy5ZeFTr5zaiB6HaO7vHQaUn6Oa5V8Nji3FraCC2FBJOntttfkAQ7fJcQTnZWEVLqWqEX2fY38qfVAvySeE5JVBohAEVlsRfJ038GV3n3hVsYceWJx4lJSJldNQnT+g0vLf2TFRiDvZOHFJ46tbr3SX5OBm4f5GGfTRT/LY=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from AS8PR08MB9792.eurprd08.prod.outlook.com (2603:10a6:20b:613::5)
 by DB4PR08MB9407.eurprd08.prod.outlook.com with HTTP via P2P;
 Wed, 23 Dec 2026 10:51:32 +0000
Received: from AS8PR08MB9792.eurprd08.prod.outlook.com
 ([fe80::dcb0:37c8:d77c:438c]) by AS8PR08MB9792.eurprd08.prod.outlook.com
 ([fe80::dcb0:37c8:d77c:438c%4]) with mapi id 15.21.0731.009; Wed, 23 Dec 2026
 10:51:31 +0000
Message-ID: <8bb573ac-5f36-419a-9075-4a0da94bb351@arm.com>
Date: Wed, 23 Dec 2026 10:51:30 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 00/22] arm64: FF-A runtime transport for EFI variables
To: Ilias Apalodimas <ilias.apalodimas@linaro.org>
Cc: u-boot@lists.u-boot-project.org,
 Abdellatif El Khlifi <abdellatif.elkhlifi@arm.com>,
 Tom Rini <trini@konsulko.com>, Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Simon Glass <sjg@chromium.org>
References: <cover.1794221712.git.harsimransingh.tungal@arm.com>
 <CAC_iWjJJdWmZGE-bn+NZhY6Uf9PVkpVLB4i+Oj+mMtLz0MAxSA@mail.gmail.com>
Content-Language: en-GB
From: Harsimran Singh Tungal <harsimransingh.tungal@arm.com>
In-Reply-To: <CAC_iWjJJdWmZGE-bn+NZhY6Uf9PVkpVLB4i+Oj+mMtLz0MAxSA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: PR3P191CA0027.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:102:54::32) To AS8PR08MB9792.eurprd08.prod.outlook.com
 (2603:10a6:20b:613::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AS8PR08MB9792:EE_|DB4PR08MB9407:EE_|CPH1EPF00000521:EE_|VI3PR08MB146469:EE_
client-request-id: 6d5fd618-f4b2-479a-8b31-ccf4fe9edd6c
request-id: 54e446c3-8b7f-4407-1825-08df60e2b46c
X-MS-Office365-Filtering-Correlation-Id: d82c4285-1f58-4d78-7c1e-08df60e2cc52
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|18002099003|22082099003|261026140227099003|261028144727099003|10067099003|261026121527099003|261021123027099003|261102123227099003|261021121427099003|261022105027099003|261009223027099003|261021135927099003|261022075727099003|6133799003|56012099006|4143699003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info-Original: EctooPDmkVU2TnKefqVxLSgcNZkrTtT3qUkMZjwW20UzOucK48x6t57Wxy6tGpU/ayz8Z9NvKdmJDPuJsykh3lgiflH8sKNW3VtbR9E8w6dZv6UPkAH066AJTa57ZeB668BoM+JTSZqsoYDmGVCTOyUM957WyWduyd/cXAh3rCMZeoKF6g+Aeex6k+WilmQFExaic1A3Pg04BS7ZtdMxIODoW7dDei1Cz+SyRshr5hLZ9l6bSMqfj486BsedkxddYdAT7vYnA+Jzj7FvF9Y5q9eFHUmaU/XufOq06yTdceHAy3sGhfqCr29s0QoK7gecJMJkv5gocxp/wBXtFcTG+sfvgGLiQPyuw5DJuNMUVRcJhfiJBne43wArdEnMRhbd/tLGLtsvzaHZHhRpfPFqEz163d1AIwqx9nbX8nwVcsji3Pd39b7LYqnLlrqPIrpfKC5+OlDDeC7sNiozLzb+rIF/7cvOeKk88e+MA00wSTabK5RR8Ds4t9c/WWXSVQ849Wykvdo65kyB7Kos6MAjljeNaDSpfr+IMwQDjOMHY9HyL1pJ1QrpiA8NygX9lPsKkmynIeQRhzeC32OBlM2EtvR4OCcpWYLklloO8wFhdIkDmoGm27Kz3i8jajR+2VN4
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(261026140227099003)(261028144727099003)(10067099003)(261026121527099003)(261021123027099003)(261102123227099003)(261021121427099003)(261022105027099003)(261009223027099003)(261021135927099003)(261022075727099003)(6133799003)(56012099006)(4143699003)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: GT7h0qhclMwzckB9IGARTeib6fMVDvJwgAUrgAVYUTE7DZ/42hb1QV4ODLTsw7n5x0iPwaqiafYGmRddGX1RMedrsIRheTc8eS8m+wIUdgqh3neoF0qDuuXtrPnDq3igcgRPepf7F9ndGCjD6TD8g+PpcTSG90gBRJbvzz8LD5CdJp91YiuVnp0VDeKYt/Mu+xCikeelEiSN2ju5/GoCU6ecquMJeb36Yi9UrUOaAHDQgwzc+j41TYo1vDQKC4Y+jxJjHE9gWRCfW9+ufJ6Y37+Y1DB3wmvc70z7hUoZR086JfMiINdb7+cbE8R0awWunnizXoEAVGVLpRTrxYFj9w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB4PR08MB9407
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: CPH1EPF00000521.eurprd05.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: 54e446c3-8b7f-4407-1825-08df60e2b46c
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|14060799003|376014|82310400026|35042699022|23010399003|18002099003|22082099003|10067099003|261021135927099003|261028144727099003|261026140227099003|261022105027099003|261022075727099003|261026121527099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|6133799003|4143699003|56012099006|11063799006|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info: xYaQ/cfq5a+nKH0+jI0s3jkzIUeoDAsfZCggKZgEKPa7+VkxjkOd0MYZeOi0p+TMfhMP31Z+dC7JBqAP3SlaxyjMEPV9u1FiiK+H0GlGitZbxPpnXirjagUnPBAJacASn6GmkB+dyiNSN0EoHXgC72iVp4Z/hgsxPMl91YlqrIxbaAbrKcTyyhtkGz6ChbtxPihVBSxX9QsbANx5tFeJmGyznjXgVCwS+wJkKMROPSeoByeKif7bl3J1VHmXnrZlJ2k+wFgUcyuE+N8Fc/CBGlhOhsJQjz3STCPdcgOgJAAMu6Nk8KrYFRROIIyzGuQSmHcarBK6kLBw0VVp20D2PttTK6u6lWf9sc9OLMZ7KN9jpL+9LLwfKz901jkf9JIBxoo9Y8I+4ViF31JecSyHcHTmHNHMDpH8l5BCQpbGXBHRRiavr9wgEYhARqQuc77BXwrFKz+YduEWVZWioYuL5J6Gi+xztHO+Px5Hrng++zXzNC1kHG9NOUWsDlaaQDAko5uVCQB+OiFOIfKpwb/9VWoBuToMXtNkpftAPei2OYxLVIRYnpNItlp5lrqRYuc71HYE/pkyjQFW1mxRWHAt3CpG3eLeSyl5NBNqQNbkBCyn3XU6Xl30EF7U77WUOzg00RmZop59qb8s300LpAkFeA==
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(14060799003)(376014)(82310400026)(35042699022)(23010399003)(18002099003)(22082099003)(10067099003)(261021135927099003)(261028144727099003)(261026140227099003)(261022105027099003)(261022075727099003)(261026121527099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(6133799003)(4143699003)(56012099006)(11063799006)(13003099007)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: f9Zwciv9B23A01Xnf+JuEsh8nmSqQBwn5T/grsI3MTFN9jkzUdV8Jz0pzNkEOVj2UtpPK6TYaGdSzF3MoHgHm9jsCjD9ago8iqs+xlGSkelndIrf7i0CtYcHx7dayAAvbZO8gOOtZQ62n/hG/W2Fc8+4gsPgIPSBr21OBKNQv7pW/Uyw0yyeqSaBq6dd//sazJJDoryKmprsI36KLiR+F59nVjRmOylvPW6ocEtAChxQgZYH7iNGyD4DRA7uHSPBWhM/SQZ3xyfid9DLNWd823kCjCOCyv5mwbfvc3UFPTxVd92YIZ8D8BX1qymPsU3QhhXsuA/WUp6GpHdQ9qDqx6CeiYuKbsHx3IkfvnhJjTZthnjaRlqjhljnhaF8K+211CPsJMAf3DZ68Xu1hYtAi+JDVwgE8nl1xSLRmg2/yBG8jZoGrenNIEm2+1O/LGYk
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 10:52:11.3277 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d82c4285-1f58-4d78-7c1e-08df60e2cc52
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: CPH1EPF00000521.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI3PR08MB146469
X-Mailman-Approved-At: Wed, 23 Dec 2026 13:44:01 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 16/11/2026 20:00, Ilias Apalodimas wrote:
> Hi Harsimran,
>
> The CI is broken on this one
> https://git.u-boot-project.org/u-boot/custodians/u-boot-tpm/-/pipelines/2=
063
>
> We are already in v7 and skimming through the patches I found more
> things that will break EFI runtime. I'll add comments in the patches
> later this week. We are on v7 and I'd like to start making the
> patchset smaller. You need to break this down and send a series of
> patches that are already reviewed/acked (the ff-a arch parts?) so we
> can move it forward.
>
> Thanks
> /Ilias
>
Hi Ilias,
Thanks for your feedback.
Apologies for delayed response. I will address all the review comments
on v7 and send the new patchset soon for review.

Thanks
Harsimran Singh Tungal

> On Tue, 10 Nov 2026 at 11:58, Harsimran Singh Tungal
> <harsimransingh.tungal@arm.com> wrote:
>>
>> Hi all,
>>
>> This series adds FF-A runtime transport support so EFI variable runtime
>> services can communicate with the secure world after ExitBootServices().
>> It also extends tests, documentation, and Corstone-1000 configuration to
>> validate the runtime path and keep boot-time behavior aligned with the
>> runtime flow.
>>
>> Changes in this series:
>> - Add EFI runtime-safe memset helper and FF-A runtime transport support.
>> - Add runtime-safe FF-A direct-message handling and ExitBootServices set=
up.
>> - Implement FF-A runtime communication in the EFI variable TEE backend.
>> - Enable EFI runtime SetVariable(), GetVariable(), GetNextVariableName()=
,
>>   and QueryVariableInfo() over the FF-A transport.
>> - Add sandbox FF-A runtime transport tests.
>> - Extend EFI selftests for runtime variables and enable bootefi selftest
>>   on Corstone-1000.
>> - Document the FF-A runtime transport and runtime-variable selftest flow=
.
>>
>> Testing:
>>
>> Tested on Corstone-1000 FVP with the Trusted Services SMM Gateway SP.
>> The instructions to build and run the Corstone-1000 FVP are available at=
:
>>
>>   https://corstone1000.docs.arm.com/en/corstone1000-2026.05/user-guide.h=
tml
>>
>> The SMM Gateway SP provides the MM variable service and exposes the MM
>> Communicate endpoint over FF-A direct messages.
>>
>> The EFI runtime variable selftest was run in two phases. The setup phase
>> creates a non-volatile runtime variable before reset. On the U-Boot
>> prompt:
>>
>>   corstone1000# setenv efi_selftest 'variables at runtime setup'
>>   corstone1000# bootefi selftest
>>
>> Then reset the Corstone-1000 FVP and run the verify phase. The verify
>> phase checks that the variable is available after reset, then exercises
>> the runtime get/set/append/delete paths. On the U-Boot prompt after
>> reset:
>>
>>   corstone1000# setenv efi_selftest 'variables at runtime verify'
>>   corstone1000# bootefi selftest
>>
>> Both phases completed with Summary: 0 failures.
>>
>> Additional testing:
>> - Tested the OP-TEE/non-FF-A QEMU setup by booting Linux through U-Boot
>>   EFI and mounting efivarfs successfully.
>>
>> Changes in v7:
>>
>> Address Ilias Apalodimas's review comments:
>> - Rebase the series on top of U-Boot main.
>> - Fix per-patch buildability of the runtime variable patches.
>> - Move the u16_strsize() runtime annotation before runtime callbacks are
>>   installed.
>>
>> Link to v6:
>> https://www.mail-archive.com/u-boot@lists.u-boot-project.org/msg09457.ht=
ml
>>
>> Link to v5:
>> https://mail-archive.com/u-boot@lists.u-boot-project.org/msg05824.html
>>
>> Harsimran Singh Tungal (22):
>>   efi_loader: add runtime memset helper
>>   arm-ffa: store boot-discovered runtime data separately
>>   arm-ffa: add runtime-safe FF-A SMC wrapper
>>   arm-ffa: add runtime direct-message support
>>   arm-ffa: reuse direct-message helper at boot time
>>   arm-ffa: enable runtime context at ExitBootServices
>>   arm: cache: keep range maintenance available at EFI runtime
>>   efi_loader: add MM SP status mapping for FF-A variables
>>   efi_loader: make MM transport selection runtime-safe
>>   efi_loader: make FF-A MM SP notification runtime-safe
>>   efi_loader: make FF-A MM communication runtime-safe
>>   efi_loader: reserve FF-A shared buffer for runtime variables
>>   charset: mark u16_strsize() as __efi_runtime
>>   efi_loader: enable TEE runtime SetVariable() over FF-A
>>   efi_loader: enable TEE runtime GetVariable() over FF-A
>>   efi_loader: enable TEE runtime GetNextVariableName() over FF-A
>>   efi_loader: enable TEE runtime QueryVariableInfo() over FF-A
>>   corstone1000: enable bootefi selftest
>>   efi: selftest: add runtime variable tests with non-volatile storage
>>   test: dm: add sandbox FF-A runtime transport tests
>>   doc: arm64: document FF-A runtime path for EFI variables
>>   doc: bootefi: note two-phase runtime variables selftest
>>
>>  arch/arm/cpu/armv8/cache.S                    |   8 +
>>  arch/arm/cpu/armv8/cache_v8.c                 |  20 +-
>>  arch/sandbox/include/asm/sandbox_arm_ffa.h    |  16 +-
>>  configs/corstone1000_defconfig                |   3 +
>>  doc/arch/arm64.ffa.rst                        |  88 +-
>>  doc/usage/cmd/armffa.rst                      |  11 +
>>  doc/usage/cmd/bootefi.rst                     |  31 +
>>  drivers/firmware/arm-ffa/Kconfig              |  11 +
>>  drivers/firmware/arm-ffa/Makefile             |   4 +-
>>  drivers/firmware/arm-ffa/arm-ffa-runtime.c    | 294 +++++++
>>  drivers/firmware/arm-ffa/arm-ffa-uclass.c     | 114 +--
>>  drivers/firmware/arm-ffa/arm-ffa.c            |  16 +-
>>  drivers/firmware/arm-ffa/ffa-emul-uclass.c    |  49 +-
>>  include/arm_ffa.h                             |  16 +-
>>  include/arm_ffa_priv.h                        |  22 +-
>>  include/arm_ffa_runtime.h                     | 191 +++++
>>  include/efi_loader.h                          |   3 +
>>  lib/charset.c                                 |   2 +-
>>  lib/efi_loader/Kconfig                        |   4 +
>>  lib/efi_loader/efi_runtime.c                  |  20 +
>>  lib/efi_loader/efi_variable_tee.c             | 780 ++++++++++++++----
>>  .../efi_selftest_variables_runtime.c          | 715 ++++++++++------
>>  test/dm/Makefile                              |   3 +-
>>  test/dm/ffa.c                                 |   6 +-
>>  test/dm/ffa_runtime.c                         | 123 +++
>>  25 files changed, 2031 insertions(+), 519 deletions(-)
>>  create mode 100644 drivers/firmware/arm-ffa/arm-ffa-runtime.c
>>  create mode 100644 include/arm_ffa_runtime.h
>>  create mode 100644 test/dm/ffa_runtime.c
>>
>> --
>> 2.43.0
>>

IMPORTANT NOTICE: The contents of this email and any attachments are confid=
ential and may also be privileged. If you are not the intended recipient, p=
lease notify the sender immediately and do not disclose the contents to any=
 other person, use it for any purpose, or store or copy the information in =
any medium. Thank you.
