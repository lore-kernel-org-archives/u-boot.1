Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7557A606A31F
	for <u-boot@archiver.kernel.org>; Fri,  1 Jan 2027 02:01:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ahY83cpi;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=xCasVEXf
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 51F2960668;
	Fri,  1 Jan 2027 02:01:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id L0zd7g7fu5_v; Fri,  1 Jan 2027 02:01:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 8E0A46066A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798768899;
	b=dVlCABk0NBjHOtQZLPjttIjAPZBSlnLxlfrd5+y++QKCBL4NuG7W3V8hZ6FEMDQwQY6K
	 rH/Yj0aokAEdzjfJ4B/uMmAXwI+StEAwAcBHXNtAUy4w0t+xifL0t9Jo6mERFqdqvQdqw
	 g4SdWh14tJYCeVkapkbkfdG4CzG0+DOqSdO4VuxJChaAxksJYG0KtBP+z2dMX67m6ByRt
	 IimHyJK0smNUW64Ci+k7Vz9K4McCLyEALp3q1AS6/iC9t0EPhM0M68AYKY74cZQ1rrWbB
	 s2eNKFsTyXa9XR1zBiOdH5a5RjPR1wiOBEX/Bqni4o5yI4Z6m0ZF6PgWp90FABN172Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798768899;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:Date:Subject:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=NC21L0pFr2x58Qcvza4O+dXGTzIo59c8eHIq3YtpjX4=;
	b=W+soJCa6ld1kwtDAC+tqKtuFlcyw0Gu6GbiWYTGyNeKN2UIRcVmKzGYXtL+jU694thQu
	 QKhtKIjJQYUwMAPxdqqEDObZ7mcOUlqkKH3j24RfGLtw6EkjCRSs0V4kub+40uQrvZIQG
	 2IyUk77Cx3fRK7JYT4lqDk0mKTBHzsgplHhC8d3qsJ1BQR8YnqfpfVO2vmelCK/jb9y1s
	 FiikOF1FwC68LtQ9Ux+MfVR3HPeKPQhGDK1zlyxM1MQPpa8xZQDnsdoW9QVuX1qzTyGle
	 njRBJuimIppIVNlGezy6Z4mbxaAKGyy6VTE2nqa4Y0QAWU8luAa0ZlCVyS3Ekh4BK8g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=fail header.from=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=xCasVEXf;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798768899;
	bh=NC21L0pFr2x58Qcvza4O+dXGTzIo59c8eHIq3YtpjX4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ahY83cpin+KNaoOzgbZi/hugLZKO+1gWypZeOEfN2s+b7ssCmOPP6HTiaj44H7M0k
	 ZgYTJlMFOkWwJkVOumkqZGQaW6QkRsl05kJqxop/KJJ7SCA/eEZRhbe15a1oiRiUNq
	 4b/t+lNsT1uzM+JKE8gHqhTGOnOW7N8DraA3pIftt6jnU+D4nBNkNJPDPktqi6mVdP
	 Cav+cawYL3J0pRGmFm4Ev3Q1B/D7yQcAwjejgwNI6sYeDCcUyu0XKS751Rttog+YNo
	 IumGASH2sYZecjx/YYGSlI4/NWfomnCbtWQEqqo3SG3lgnPUN1xeYwTuKsMfLpZGVk
	 fjfmuVjHeg23Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8E0A46066A;
	Fri,  1 Jan 2027 02:01:39 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id A97341299
 for <u-boot@lists.u-boot-project.org>; Fri,  1 Jan 2027 02:01:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9B7CD60668
 for <u-boot@lists.u-boot-project.org>; Fri,  1 Jan 2027 02:01:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nSRvrfIVLJbQ for <u-boot@lists.u-boot-project.org>;
 Fri,  1 Jan 2027 02:01:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org A87E46066A
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c207::3"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c207::3;
 helo=mrwpr03cu001.outbound.protection.outlook.com;
 envelope-from=peng.fan@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com
 header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-NXP1-onmicrosoft-com header.b=xCasVEXf
Received: from MRWPR03CU001.outbound.protection.outlook.com
 (mail-francesouthazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c207::3])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A87E46066A
 for <u-boot@lists.u-boot-project.org>; Fri,  1 Jan 2027 02:01:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NC21L0pFr2x58Qcvza4O+dXGTzIo59c8eHIq3YtpjX4=;
 b=xCasVEXfJ/0r7o5hizOsyJJidc5yClgY72lP4KBDdpbd7xTZC5AEMfWn3ZpSYIW7ilUvHN6GnwywZiHIMdvWfzyS6jJNkLzKbcfQeLmbtLC++4Ur4s/nMVCiEJ3Ob/FLjqn52Q2pFD2ysnNzFoDz/7HjNmu1/214duYhDjlF3zJyd++T5SvSE34aVDvEjpTfp8cbCGu86oLE4ePJO7b0iLfTJwdRP6MdZyLECcQig9VZ74PwL1jFqm0mcZMJRhPSOCZbBlpy4vmCKtGx7P0upI3hOXNdtBKAVXCdLEriSg8Us/4Cacfm74Jxuss2Vul2NXKHG6U2XLCfU0/eh34FiQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by DU4PR04MB11361.eurprd04.prod.outlook.com with HTTP via P2P;
 Fri, 1 Jan 2027 02:01:30 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0779.010; Fri, 1 Jan 2027
 02:01:30 +0000
From: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
Date: Fri, 01 Jan 2027 09:56:53 +0800
Subject: [PATCH 2/4] Kconfig: make CONFIG_FRAMEPOINTER available on arm64
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20270101-dump_stack-v1-2-4995fb517cfb@nxp.com>
References: <20270101-dump_stack-v1-0-4995fb517cfb@nxp.com>
In-Reply-To: <20270101-dump_stack-v1-0-4995fb517cfb@nxp.com>
To: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>, 
 Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 Casey Connolly <casey.connolly@linaro.org>
Cc: Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>, 
 Massimo Pegorer <massimo.pegorer+oss@gmail.com>, 
 Greg Malysa <malysagreg@gmail.com>, 
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>, 
 Thomas Perrot <thomas.perrot@bootlin.com>, 
 Josef Schlehofer <pepe.schlehofer@gmail.com>, Peng Fan <peng.fan@nxp.com>, 
 Heinrich Schuchardt <xypron.glpk@gmx.de>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: SG2PR02CA0127.apcprd02.prod.outlook.com
 (2603:1096:4:188::7) To AM8PR04MB7874.eurprd04.prod.outlook.com
 (2603:10a6:20b:24d::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|DU4PR04MB11361:EE_
X-MS-PublicTrafficType: Email
client-request-id: 1b811a6c-daa6-4523-a1c3-b37e718fbb31
request-id: ed319727-92c5-4f36-b3b2-08df67ab26f0
X-MS-Office365-Filtering-Correlation-Id: ed319727-92c5-4f36-b3b2-08df67ab26f0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|261223233116899003|19092799006|23010399003|366016|1800799024|56012099006|11063799006|261009223027099003|6133799003|18002099003|22082099003|261102123227099003|261021121427099003|261021135927099003|261021123027099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info: gmdp8Z5PO3z6RrVADuezU5O+EPZJQaQUrt9ooe8V4xbpdWtkjsx4D9MbEB0/5Q2BnHOe7vx2zcSOIg0tgGf4cw5NoHWP+VXcqJ5qXXn9xpeHrybhhsx+6GZDfUHsx1x0Ot4oEsJNKtq/QK56c/Adw08XusP3fmZn1QO8nVQctIg0vAc1FdN+U2r4Wb6G5LSvdXr0gjjsfg5UB20WRirAQ6hPqjIqO4VxxrO1X4GB4E8piZTIiHNbW/PhdfRqwQ+cigixnAVl7/ylexsbjGOt+4QyDIpKFJ1Ce0dLIhjmhQlau5a0ELXQKHKNsms0TiqetsPngKPoG/FwLv0+ip+tNBQhlumbx10+7wr7PzeC9Ca8rvhtuozG+W539riDi0dw8l3uuuGt7D90AmPfo1JyxTb7Df82Q+lLmtVly0c4WLmzgkaJv7rvWBVM5SF+xymUH12UhEiNi9P3MB1BhZdzCEUmhQ2pUI2DI+MDQegJbZi1sDValeDcRif2nwuuyFRKW1ZwRqCU9KMi/B1qd+Dz0KBED/I2sgoYpYsghSkxGcxGrjtdvMxvWPvc0iSeP2p2iWGH7cluQxVxAsXFmR5dV0GbCogJXyd4SxvOVHrngId6CCz1dXLeJmXWDZ1HwyVEM0GZ+Pxc/NsDZJXTON82WUOJUI14pCiSwgenkdbXKdU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(261223233116899003)(19092799006)(23010399003)(366016)(1800799024)(56012099006)(11063799006)(261009223027099003)(6133799003)(18002099003)(22082099003)(261102123227099003)(261021121427099003)(261021135927099003)(261021123027099003)(261022075727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eEdrbVo1SDFSWWUzc0RJbzUxa1krNVpRNXI5UWZvVXZnQ3BnVTZPT1dkQ2lH?=
 =?utf-8?B?N2FFSWsyVGJhWXE3TjhnRFRTa3B5YmlqcXJMc1ZOZmhlMVdyWkFPYTg1Qm90?=
 =?utf-8?B?SnFOczFpcHEzL0JmdEZ1WjFuNjhFSHNhMjhtTEE3T3gzQmNDMVBpeGhzSTha?=
 =?utf-8?B?dFhKTExTZEN1blFObnZxNnYrOFBnUjA3RWc3Sk1mK1ZOcjRJY01wOWwzbGtF?=
 =?utf-8?B?KytBb1FPczBza2xDd1lRVk04YnVKMWNKdVl4by85VFNOMVFtZHMya2xCa0Nr?=
 =?utf-8?B?SUtsRTJUaWFtYkZvUGxMVXhnWWV2MlAyNCtlQ2Y3RkhZNjFUZWNycTUwa2Ew?=
 =?utf-8?B?bEZ4RkVCdWhjVStTNTFRa2VBZE1hYncxeE84VUE0ZjVaenN2L05CY2ZIOXlo?=
 =?utf-8?B?a3B6UzY1d0pONXFQTG04T3BYcXVEZGFlZ3hBdloyY0J4TFBzRGovdkF1RHVV?=
 =?utf-8?B?TWhxMUE5OGFlbUN1K2VBMVJaVVpNR1pzdUIrakVxbXlXdTJDNFFJTVIrV3BP?=
 =?utf-8?B?Y0hTdURQZm4rK3dFNEg2K25UK0lQSGt2b3FURWVuUHNsTXVjTDVDVG9uQUh1?=
 =?utf-8?B?WDJjQlFsVklRSGZzSGpuK1c0dEg2ajNJOWFHb3Y1bmszK1I1QmZ6UHM4a0FZ?=
 =?utf-8?B?aWxOOEVROVU4a29MTG5SWlF5dzk0eHE4MlZFZS9paUdUNWJMTytIWkNFMWIy?=
 =?utf-8?B?dGZ3Sno3eEx5M0ZUa0ZraXR3dHlmVWEvbVdSb2ZlaktZMFk3N1JsVjJnT3ph?=
 =?utf-8?B?OFZCRThsTmVXZlR5MEo2UUc1NWxLMzlRcTN0dFk5K2NxVWhCMmxxRzFOdjhX?=
 =?utf-8?B?eUVtdXVTcWV0UExmRG1oeXBrWU1wUlhISHlSaE93S0ZxOWErL3NVUDZYb0t5?=
 =?utf-8?B?TlhaWjQ2MWRqd3lVTXdydXZYbjhtSC9MYVFURm4zTUdCNThZbkV5N3BuL0pY?=
 =?utf-8?B?czhjL2ZrZVl2QjVIVUEzdk1rc1dDWFdpdXZJVHVzRmVIdVlwclI5YXYzSnlU?=
 =?utf-8?B?SzRpNm84M1llazk5bnF4N2xZeHVob3VGeENXRTE0R0NJcmFZVU14THlkWWJx?=
 =?utf-8?B?N3RlYkM1VDVRM0VwbG12eGVwWnJHWVJmbTBUSXorQTk5YmxLU0Y2d3RYMXgr?=
 =?utf-8?B?Qy90NmhtZWZuMWtXYlJ0aTB0cUZ1Rk5mdW9oWVJZL2Fia0tuMldIaTJwa3pS?=
 =?utf-8?B?azRVajBXcE1RbnZhWXBOSy8zZ3ZMT2lFa0lXVFBPenQ2blVuejNmVmVtM1ZG?=
 =?utf-8?B?SUVnVmliMjFVYjUybDV4TkJnbEhRcFovQ1psNnY0WWIvVjJtRWMzcjdqbVho?=
 =?utf-8?B?RVE3YjBuRVF6dFhpSFZOb0FBZVh5ZHFWelJMQVFwdVBUQmJmQ0ZPMm90eU8z?=
 =?utf-8?B?M3Y1NFhjZ0pKT0R3TDUzRm0yMHZJWHVWWXNaMUdWUUxQZkFudkZCY0p2NU5v?=
 =?utf-8?B?aE14L1FHM2pPeGdjU3hqS1BwWDgyUlIzQkhhaDA5bGE3N0ZNK3NmR1VPbmpL?=
 =?utf-8?B?a3RkTkE1QjVzTzU2OFowSzJCTlg1QndCWlIvRVU3T0hITWFpVGVlSTVWL29h?=
 =?utf-8?B?TUhhWUliMVJrUVlkSzVZbzJoWlBjanRIYTFtTFFJRTFMbHdQN0Vjc2pTclZN?=
 =?utf-8?B?SXFzcVBnZGt0cnFXQTVuR3lmcGhtZlVNM2FqOFRxbmRIUFEzOGJXN3RlckNn?=
 =?utf-8?B?UEpyYk8yaHRPbjhtTmNWU3IyNEJVNGtOWGZ2Wm5RTnAzeUs1dWZ3aGljU1Z3?=
 =?utf-8?B?ZFZSNU9xSzhyTjZrVUYxUFhTNHkvRWd3VXluWW9TN2VQRzgwd0JIeUxKdXly?=
 =?utf-8?B?S2t5eGdnQVdyK1hWM2N3R2x3ZHFsc3JBOTYrRkc5N2I4NkFJSzZlVW5SNk9o?=
 =?utf-8?B?VkswMy9WRS9zb0c1WTdKazhQL1V2Vk41MnFkUXZrM1d4cnljTVEzN2Iyamdi?=
 =?utf-8?B?NTUwV3BkcWhpK3hNSkFPbS9xNmRka05aUkdrTmwxZTFDSHNDUGczOUFsTStk?=
 =?utf-8?B?VWpKTVVMOENkUWtZeVpVZkl2V3FQRFNZSjBVc1B1WkVmazh5R05GUDNiVng1?=
 =?utf-8?B?UndmcUtJWkRRMlh3K2k0UjYyOURLSHJPdlVGNkdDMlVTcVlrbHFvbGhXYWZ1?=
 =?utf-8?B?V0dmRDRZdzFzbHlnZXJjZXhtTmlIaEpCQTlHdzZnSlpRZGEzb04vQUdGNzM0?=
 =?utf-8?B?cTMxZjRTSktVK1JOTEVqdWh5a2hHK1VVb2Q3c2Ntb3IrV3psYkpQSHFrYllO?=
 =?utf-8?B?SmdQMHE4ZWdjekwraGxvVHE2YmhSVzBSa2ptQnNtcWhuWUMvQnMzcVQ1aHNT?=
 =?utf-8?B?NWVqd1I0a0o5NU1DOXVwRE9jNXVnSDc0QWt4L3pCeDd5ZlhyTk9iWXNIblJw?=
 =?utf-8?Q?9i17KFLXMVpG+bS48/k6WRt52AagAN+6ksUwC?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ed319727-92c5-4f36-b3b2-08df67ab26f0
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Jan 2027 02:01:30.1583 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wWYdlCYfsgP7piX75gtXkp6V0lBVCzpnc2V0Db8TONYaeUqIsy7EbucUuCJ1KaZKQ12ZWkCHrBoMdEVzMlxW318zIadJz1mqrymIacHY+f2NLqwC2VTe6oxA4jM7QrW7
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4PR04MB11361
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FORGED_SPF_HELO,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	T_SPF_PERMERROR,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Heinrich Schuchardt <xypron.glpk@gmx.de>

Move the frame pointer configuration to the generic setup section as it is
applicable for multiple architectures (RISC-V, arm64).

Signed-off-by: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Signed-off-by: Peng Fan <peng.fan@nxp.com>
---
 Kconfig            | 25 +++++++++++++++++++++++++
 arch/riscv/Kconfig | 21 ---------------------
 2 files changed, 25 insertions(+), 21 deletions(-)

diff --git a/Kconfig b/Kconfig
index 93b84a31b0d..9a405c5cf33 100644
--- a/Kconfig
+++ b/Kconfig
@@ -179,6 +179,31 @@ config CC_COVERAGE
 	  Enabling this option will pass "--coverage" to gcc to compile
 	  and link code instrumented for coverage analysis.
 
+if ARM64 || RISCV
+
+config FRAMEPOINTER
+	bool "Build with frame pointer for stack unwinding"
+	help
+	  Choose this option to use the frame pointer so the stack can be
+	  unwound if needed. This is useful for tracing where faults came
+	  from as the source may be several functions back
+
+	  If you say Y here, then the code size will be increased due to
+	  having to store the fp.
+
+config SPL_FRAMEPOINTER
+	bool "Build SPL with frame pointer for stack unwinding"
+	depends on SPL
+	help
+	  Choose this option to use the frame pointer so the stack can be
+	  unwound if needed. This is useful for tracing where faults came
+	  from as the source may be several functions back
+
+	  If you say Y here, then the code size will be increased due to
+	  having to store the fp.
+
+endif
+
 config ASAN
 	bool "Enable AddressSanitizer"
 	depends on SANDBOX
diff --git a/arch/riscv/Kconfig b/arch/riscv/Kconfig
index 5a83db9b7a8..489c4309fed 100644
--- a/arch/riscv/Kconfig
+++ b/arch/riscv/Kconfig
@@ -177,27 +177,6 @@ config ARCH_RV64I
 
 endchoice
 
-config FRAMEPOINTER
-	bool "Build with frame pointer for stack unwinding"
-	help
-	  Choose this option to use the frame pointer so the stack can be
-	  unwound if needed. This is useful for tracing where faults came
-	  from as the source may be several functions back
-
-	  If you say Y here, then the code size will be increased due to
-	  having to store the fp.
-
-config SPL_FRAMEPOINTER
-	bool "Build SPL with frame pointer for stack unwinding"
-	depends on SPL
-	help
-	  Choose this option to use the frame pointer so the stack can be
-	  unwound if needed. This is useful for tracing where faults came
-	  from as the source may be several functions back
-
-	  If you say Y here, then the code size will be increased due to
-	  having to store the fp.
-
 choice
 	prompt "Code Model"
 	default CMODEL_MEDLOW

-- 
2.51.0

