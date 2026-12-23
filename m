Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14413606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 20:46:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=NbWlFL8d;
	dkim=pass (1024-bit key, unprotected) header.d=mysnt.onmicrosoft.com header.i=@mysnt.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mysnt-onmicrosoft-com header.b=ejeJ7oFT
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C3CE9608B9;
	Wed, 23 Dec 2026 20:46:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AQaOpUT-HfWS; Wed, 23 Dec 2026 20:46:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org D4DBB606F5
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798058803;
	b=lvWcEFC26PuXhHlRGwdzbC9L+Vgb5/vlWIecrfFG2p8EaXvUlfcEmfW7yw12rRoHwUwy
	 YvpZooQPMh8erjSp0gGldh2yLXZwjQ7lcD854LRQfjysCRTGfvYAvTmXvAf1uSGKpfklC
	 uPZv4nl9EJ33SNXlBb2TkBcQgizBwVgU2cIMqWgN3X19RvUwsymrz/00CTv9xZc/x/9lT
	 wAo7lYCPz/Xfb7ElbMWH9GFX+OANYv1YkVVneSWNKuhkP1diNG8dNVylXBBuRfsVdwEoe
	 X1/Ssh8tl9x6scuzCHzcDVGclZ3JNzF2bBkT+QCw8bRsywQ3F5AyPqKMl9kqlWV1BHA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798058803;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Message-ID:Date:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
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
	bh=KR7csh1kH62Be+4IFnGn/yUHweTUbrUk/qa9o5t85d0=;
	b=Dw4wGzqDqAZxzcOHPwOmmJllM5oggN5s9Q4dWXDFMe96+Krh/f7w1mPgMtCMxoSsFqdL
	 zBgtgrORNRNpCrMPSrqmYfC+21QQLj6h9v7F3Skjk50C7GQBFIVFFV19pcpbsZPrX1i9D
	 QYrXw7aRA0l8UHLANsFKYNv0piE/DOHV6r0ni5qWF0VQEgGreI6HcxOJyLkXboujAzvvZ
	 qfuLOjdKAJDhGifeRxG2wUmw5Z2GgOrsCiGVVgG/zL3Pd2On18pTpaYLfy5XiC+rmldnq
	 4HjfvcTc+ONcal6W8aNJaoMAd1IUrngpdSDiA+ULofP4nrhQ54bcIXecPmoL/1LF8eA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798058803;
	bh=KR7csh1kH62Be+4IFnGn/yUHweTUbrUk/qa9o5t85d0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=NbWlFL8d2U+d9KAuTV9pye9L0R2Hk2xFasulYUpHT9mOcehfZ6ZVU8AUiivl/PLF1
	 0BPhbrL4B6OhSsReOb/OCdntrrWRTs9Cpmz0f7LpNaxx+Vy7x/ROfstSd4iCoNEJGf
	 SF44Ndc66KtFC9GVO1g++X7VygcdLC7o09EaxPk+iyA8iz9gob0zYl+kMhOj+SLJQJ
	 X8cm6ktN/4tthU/adf3ldl+Q4Yot+vnkVEfPouRupcw6cGiwIt4LF+IYhMw22zCBDY
	 jdgvc3o178llPZXeZAZtcIq+AvHsomNnx1lboiIG6hQ3tjyeNKLO+RsDBR247lkdTS
	 tTcKqVpbxM6aA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D4DBB606F5;
	Wed, 23 Dec 2026 20:46:42 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 84F502A8
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 20:46:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6931C8097A
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 20:46:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aiLE44RBgA1C for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 20:46:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 6C77B80974
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c207::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c207::3;
 helo=mrwpr03cu001.outbound.protection.outlook.com;
 envelope-from=frieder.schrempf@kontron.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kontron.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=mysnt.onmicrosoft.com header.i=@mysnt.onmicrosoft.com
 header.a=rsa-sha256 header.s=selector2-mysnt-onmicrosoft-com
 header.b=ejeJ7oFT
Received: from MRWPR03CU001.outbound.protection.outlook.com
 (mail-francesouthazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c207::3])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6C77B80974
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 20:46:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mysnt.onmicrosoft.com; 
 s=selector2-mysnt-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KR7csh1kH62Be+4IFnGn/yUHweTUbrUk/qa9o5t85d0=;
 b=ejeJ7oFT2b6tTUOF8KaV8MjmL6YdlYCIgIlO4E61bY1No+eAMQBaYyV/eaGaQWBwnMWmS5DRXyzA4vGbEs1OGikpq39HBIvwdt20F/+mhltT9ZZEfIU6ib+V92035EmJukZvGt0zP2GFY0kmPIlM4McwbBpN0/kS+OvBL3Yas9Y=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=kontron.com;
Received: from AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:1fb::23)
 by PAWPR10MB7846.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P;
 Wed, 23 Dec 2026 20:46:32 +0000
Received: from AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::a276:4ad7:962:da22]) by AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::a276:4ad7:962:da22%3]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 20:46:32 +0000
Message-ID: <0a1d4f4b-9d03-4a04-b4c7-e0f486bf1eac@kontron.com>
Date: Wed, 23 Dec 2026 21:46:25 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/5] smbios: Add Firmware Inventory Information (Type 45)
To: Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Frieder Schrempf <frieder@fris.de>, u-boot@lists.u-boot-project.org,
 Adriana Nicolae <adriana@arista.com>
Cc: Tom Rini <trini@konsulko.com>, Raymond Mao <raymondmaoca@gmail.com>,
 Peng Fan <peng.fan@nxp.com>, Daniel Golle <daniel@makrotopia.org>,
 Casey Connolly <casey.connolly@linaro.org>, Vincent Jardin
 <vjardin@free.fr>, James Hilliard <james.hilliard1@gmail.com>,
 Jerome Forissier <jerome.forissier@arm.com>
References: <20261223-smbios-fw-inventory-v1-0-6adc9ce5b9e4@kontron.com>
 <779F5137-ABED-4627-9956-228ECDBDCC62@gmx.de>
Content-Language: en-US, de-DE
From: Frieder Schrempf <frieder.schrempf@kontron.com>
In-Reply-To: <779F5137-ABED-4627-9956-228ECDBDCC62@gmx.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR0P281CA0160.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:b3::14) To AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:1fb::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM9PR10MB4277:EE_|PAWPR10MB7846:EE_
X-MS-PublicTrafficType: Email
client-request-id: 791fd891-d135-42c2-ad72-871652b56dd8
request-id: 448e1fe0-290f-42a2-9ec1-08df6135d353
X-MS-Office365-Filtering-Correlation-Id: 448e1fe0-290f-42a2-9ec1-08df6135d353
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|366016|1800799024|23010399003|261028144727099003|261009223027099003|22082099003|10067099003|56012099006|261026140227099003|261022105027099003|261102123227099003|261026121527099003|261021123027099003|261021121427099003|261022115727099003|261022075727099003|4143699003|11063799006|5023799004|6133799003|18002099003|41080700001;
X-Microsoft-Antispam-Message-Info: eajtbc2+RyHCVG7pxVjsGm54un51SEShEQuWOu1gMh6NrpGxk1qL+O+oqOVmpEdrECod2vxrqmDYwqA2fip4XXp0gEdy6V17pQ8tJtfupMTXsJJLsXq8JnGUQl6GYEkr53aF5uSuHO/+3oIlYQqi7XToiVASM2L3Ab2zNJRfYDk3p3GEtcraErsBUvfgdYhsjKW5NlBMgg5Xdw8rSkh1i7JI1V9G16vcWVgIJDKINev78iajZBxunL+g4qP5wRn6zgSVX4El9QIG5Y67OGMHmsSd25wuvLVvEg2e9vLsZU14syjoMda1rLjD2bttkreePW97gw7XwgC0qtAqeEZcX22VkqBdB5iCD10A4Odh+hmkTUpgFfEOr5dZnKNCjJIpTs6S2jSZ+cFjcn6IzWgcofcD8fWswr42dlhp0V4nDhRRO201bMHZcF6YrrzcqC/qsORAhuin3W7ewCKGfn+zLWxM685yKAncd0LBDHJupW/oSa2B00WcoI+xi/6bzIzAOaOKo0rPIElIRo1sqF2t2H2zcswf5iGG7+3gqermrdg+ob5kPqzlxrekvGPdi2mgyckc1mGtf6A9E09ReZjsKK+whOckFo0CDt4Q02TE0/qegMEhFf/WZpBUj+mO5OuGvQKSZixWQV7klwqlUhtJ/YBaDCvx0zJmhSYuwbfLVIY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(366016)(1800799024)(23010399003)(261028144727099003)(261009223027099003)(22082099003)(10067099003)(56012099006)(261026140227099003)(261022105027099003)(261102123227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261022115727099003)(261022075727099003)(4143699003)(11063799006)(5023799004)(6133799003)(18002099003)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cnJjdEk5RmZlZy81QjFjR0g0ZTYvbERJNkl2cXVpVXFtUVZUekZ5b0VyRVph?=
 =?utf-8?B?aFF6K1dCTFFPcC9tUzhoS1BRTDhwOFRCZldkaEZ6RDF5ZFZUaDllSzI0Mm4v?=
 =?utf-8?B?a0FtWDkrZU85YWFXRWJSMVVtaXp6Vkw1OEFOV3BlNnh1WEVkanNkdmRoZDQ2?=
 =?utf-8?B?dWdaNldXa1p6YUh1QzJQRFFIdG1NSlZOQTYycUlvcW1PNVNGZUdtOGZ6aUR6?=
 =?utf-8?B?bUN3WjVOcFB3Q0c2Y0Vzc0hIcmNMVTRSRnBQMnArT3YxeUZZbUp1UmIrQ3Zj?=
 =?utf-8?B?QTVSYktkQnpVZDZGMTBZbFdUZDVPWDZ2Vm9ON1QrUHhRa1hkUVRVQnE1K3pD?=
 =?utf-8?B?RlhLVWdhNnY3NDlyUFB2ZjdZZGJCbnlmZjhmTEpHa1RUT1pWU0R0akxPQW5t?=
 =?utf-8?B?NTR1K2pVbDNCdXpYWUZxcFh5UUtub2lkaXBIeWtWSUx0ckxaeTFDOHUydTlH?=
 =?utf-8?B?bGVpaVRsYWd5LyswbnVEakM5RVgxU3RzNEdiTllva3VBQzV0RkNUWml4b0h4?=
 =?utf-8?B?WU44QWFGNlR5QWh4VnpwSVh2bGJDR2hUQnV2S20yc0d5cjN0czNna2MrZnZr?=
 =?utf-8?B?b04zSERGVCtJeWtXTHVJMXhqc3V4SGdSTFM1ZDN6aTJkdmZaeEY4eWlSaGxH?=
 =?utf-8?B?TWZmR3Yva3pYTE9WTEVma1hHVnZmbFJiMWwzMWJlMkxpZWFyY0tQYjUrQVhW?=
 =?utf-8?B?UUc2am15MGlnV0thYTluSllhUHZuTU1iMXhUUXd3ZURDbXlpeld2WEp0MEdj?=
 =?utf-8?B?bEpSUEhuYkpqaHRVZ3cwOWQyQ0oxcUhBUzIyWUNjVG4rUmFucnRjalJHaldn?=
 =?utf-8?B?RTROUGphbHZtM3NTc2tzTHZTZHE0Y0t0RWJWajlBeWx3a1pqQXE1M1p0c3BZ?=
 =?utf-8?B?RE1qb2djTGEyUTF3YWV4RVcyaEhtL1o0NlRqYWtheEFwWHdyL1NNd3YvemZw?=
 =?utf-8?B?UWxHRnZJMWpYbWVGb1BGRHcvVDRsZmpDbmx1VHNRVVdsWUxaYUF0TktJZ1lp?=
 =?utf-8?B?bVZkWTBsUUt5Z3lPaWxKM0l6anFNU0hRMHBnL05aTUZWK2VQdjRScE5jaFBq?=
 =?utf-8?B?cmdIMDlTSDVrUjVLeUpxTmFwaDZsZXNZRm4wQ04waVJLTDBqMC9ZaFdkakVJ?=
 =?utf-8?B?aDNPS0pjL0pINkhQQWpjaFVFTW9ZVlJxQ2VGYjNIRy9UWlUvVFNETSt6QzlF?=
 =?utf-8?B?ZjJLQVdqMlZmbWNlWUh0Nmk5Z0JEWmFwUU80Mlppd1U2ODY4L3F5cE1ML2xZ?=
 =?utf-8?B?TWRQOXBrcTJXK3JXUGFWTG80cW5lWkNKTUdnTGZ1SVMycDFxWUFVMlBCaHEx?=
 =?utf-8?B?Qzh0WndBa2dvcHdacVJGcmdQMUR5QllRRmVmd2FiYVVzQ1BzWkkwdTRnRURG?=
 =?utf-8?B?L3JJTWJTdW13WktMaitlclo4NmNMVnRIS2w0bW9RN3JieExMOGxOZy83b2ZO?=
 =?utf-8?B?cnk4SExpeUlrUjc0TTBpL2I4d21vTUR4ZmVLMU1BWFZCZzdUdWdidmpVQStk?=
 =?utf-8?B?L3BobDRPR2lKcXVhU21kbWptZUUwZlJISEN6dC9pYjZoY3M4WHRDZmRYa3Vi?=
 =?utf-8?B?TVNtSWwyb1JiZXJmTUQrbGNaN1dNTWJzSkNJRWViaEF3L3dIRm1wazRvc1Nx?=
 =?utf-8?B?eUEzSTJFaVRENGlRQkVHVWpBWlNXR3hsNlVyU0tmaW1IRngya0VZK24yc0Fr?=
 =?utf-8?B?U3BwcHE1bTJRWk1DaHN3NVdUMFVNUzVVY1BEb1BlL09hYVgrd0NjS3ByUkVF?=
 =?utf-8?B?K3ZXUEsySkdhdUZMYm9kNDEyYXZRd0ZnRXBxQk5vRnVMZmRLaUdNM3ZZU0hz?=
 =?utf-8?B?V0FhaTdFeUNXcTdIa0gyZzBKQ25CbXFkUW16dTVqYlFHOENFeWVGVFlUbUo0?=
 =?utf-8?B?eFBJZUhlYzl3bEdPZEZoeitodDRVd3lYaUtrbjFxNEZjd21Eb0FJK0NwUmdM?=
 =?utf-8?B?ODBnWW54ejVrOFVJclI1YUlYdUIralJ5TEpCbjFGZnhZelVJekQ2VEdrVVVO?=
 =?utf-8?B?MUVncFMwcDh1bjgwQWdxVm1KdFU3aHZZZzFackdOS2grVyszSXMzcjYrUHFn?=
 =?utf-8?B?WTMrNDdSOW5ZOU1MV0ZiUjVTNTV0MVNSTGhQbHphaTRyUlR4RjgzQUk5aS92?=
 =?utf-8?B?VHFIQmpxVHBaS3JQRU5vajJNcUNaVTc1ZjNpNlNSaVc0Nmx4bmxMS0JDK2gw?=
 =?utf-8?B?Skk2M0xkczQwUHNERmQ1R2xqSmxTRW1PZDNPQUswK0ZDRWo3a3o4TFlmc0JB?=
 =?utf-8?B?YlUzVDJlOXl2bGM0T3dGTnFSWDBWbFBQZ085ZCttYmNYVm9kR1U3Qk9EWTlU?=
 =?utf-8?B?akV1NjZCSGg0cm9mTHY2bDlQOVhYM3NmOS9NWlJOVFJMUlFyQkk2bCtMWkVI?=
 =?utf-8?Q?SdxefEnIQpA4Ik1I=3D?=
X-OriginatorOrg: kontron.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 448e1fe0-290f-42a2-9ec1-08df6135d353
X-MS-Exchange-CrossTenant-AuthSource: AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 20:46:32.5664 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8c9d3c97-3fd9-41c8-a2b1-646f3942daf1
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /sA46tNjc9nv0gQ1DtXXxtSB+sAnAWmsvnsigV2nc5bYle14GJZF+r0hM4lKNL9eDCnqdEsIwgE0cpgl8Ox3AV9CUPCxEGOpcsCJsed2oBo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR10MB7846
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-5.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Heinrich,

On 23.12.26 18:07, Heinrich Schuchardt wrote:
> Am 23. Dezember 2026 15:16:46 MEZ schrieb Frieder Schrempf <frieder@fris.de>:
>> This series lets U-Boot describe the firmware components of a system in
>> SMBIOS Type 45 (Firmware Inventory Information) structures. The
>> components are listed in a new "firmware" node in the SMBIOS sysinfo
>> node of the devicetree. This way, a board can also report firmware that
>> is built separately from U-Boot, such as TF-A or DDR training firmware,
>> and an OS or an update tool such as fwupd can read which versions are
>> running.
>>
>> Patch 1 writes the Type 45 structures and documents the new devicetree
>> properties. Patch 2 decodes them in the smbios command.
>>
>> The other patches fix issues found while using this on boards that boot
>> with booti, bootm or bootz:
>>
>> Patch 3 reserves the memory of the SMBIOS tables in the FDT. Only an EFI
>> boot marks them as reserved in the memory map, so the OS could overwrite
>> the tables before it reads them.
>>
>> Patch 4 lets the SMBIOS sysinfo driver probe without cache information.
>> Only armv8 provides it, so on all other architectures the driver failed
>> to probe and the values from the "smbios" node were ignored. Patch 5
>> adds a test for this on sandbox.
>>
> 
> Type 45 firmware information would be most useful if
> 
> * separate parts of the firmware can be updated independently
> * the information about the different firmware parts can be gathered at runtime and is not hard-coded in U-Boot.

Agreed, and I think in the next step we should probably extend U-Boot to
gather information from these separate firmware parts at runtime (if
they provide it) and make them available in the SMBIOS type 45 entry.

This series can be used as a base for this implementation and provides a
fallback for firmware parts that do not provide version information at
runtime such as a DDR firmware blob.

It also allows providing version information that describes the whole
boot firmware image in case the boot firmware is built and released as
one image that is always deployed as a whole (which we do).

> 
> If you are interested in a static SBOM, a document according to either of the following standards should be embedded into U-Boot:
> 
> * CycloneDX9, version 1.6 or higher
> * System Package Data Exchange (SPDX)10, version 3.0.1 or higher
> 
> Cf. https://www.bsi.bund.de/SharedDocs/Downloads/EN/BSI/Publications/TechGuidelines/TR03183/BSI-TR-03183-2_v2_1_0.pdf?__blob=publicationFile&v=6
> 
> It is not clear to me which scenario Kontron you are targeting.

My goal is not a (runtime) SBOM to fulfill auditing or CVE tracking
needs. We already generate CycloneDX SBOMs at build time separately. I
want a simple contract between the boot firmware running on a system and
an update bundle (e.g. RAUC).

Let's say the update relies on a certain feature to be available in the
boot firmware. The OS needs a reliable way to determine what is running
on the system and whether the boot firmware is compatible.

The SMBIOS table provides the matching standard for EFI and non-EFI
scenarios that can be exposed in Linux.

I hope this makes it somewhat clearer. Thanks for your feedback and
please let me know if you have any further questions or suggestions.

Best regards
Frieder
