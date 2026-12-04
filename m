Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E764606A322
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 18:55:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=KZ1jjDXg;
	dkim=pass (1024-bit key, unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256 header.s=selector1 header.b=mUYdShWp
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2764461020;
	Fri,  4 Dec 2026 18:55:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EU_XpLJqIMTw; Fri,  4 Dec 2026 18:55:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6D7A76079F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796410545;
	b=o7thQjQZof6SDGlWFco3+ICe6tOo2Kho8R6LjEXABWqL/DBiIXW68G6Q2J9ZYVIKqbgV
	 PJ/YZCoGpXKivyAE6jRjFidCYOZ5peqlIy65MHl8J9pI5FXBtWgmZ87vOS/GTazjHlNM8
	 Wffh3Hnoa7t//MfsXt1ZHx/rhIRlUylanhPD/tzGfXAneNnZGOS10eKCqyamj/vNLbAc4
	 SO/4XCn6MQ2e+Y0OmHDuA/BMlgerh/94JkTWSE67JA/My2urQ+V6ID9q2PSp9/Fhp8Ama
	 z30WWU1SlcW6Qf3U8jtlpp7cDpGHdgwxoJ5IBDs0HYQEwpJmXSREZpWVjGeuIiSm+iw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796410545;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Message-ID:Date:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=tLR2idNsHrbqRFo+BNIx5tjvGXIDXnRJ3yES6tI6ZPA=;
	b=GZdgcQ9osVmpNwjETgQSJ9PHNGvi9EWaFjdqDgW2wCdA5ph8mvqMvC7NT7nTP0p/hRM8
	 7g5GO7WqyPDfPEudHtc3O71wgqm3eyqbljFLFR3kCVio+fQRPLSWG5kGpR6OxL6OJFldk
	 Q9g9MLXKl+Kw/HV/ob4kM7CAMQ9pFGcuMw4WQJyHyg9LnlmtrIAqQC1jB7gtUClxflRQu
	 l9dMkU10C5r9jEWbdAJGq05Qad06iPk02inOwDK4xf5sQ2FZzzKCan4TeOx72vk5WEW0Y
	 6Mtqxc7+qpC6WajPHt/feV+shHQdaR4ZAoSw+OGkILtFJJXgKvGKzFlvdoGwofhqlpA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796410545;
	bh=tLR2idNsHrbqRFo+BNIx5tjvGXIDXnRJ3yES6tI6ZPA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=KZ1jjDXgTVE0XIkgiCN0HrMt8S3W1HgHQUbVHSz3hDkmOdNrXyV3R9j00UHoh4CJg
	 pcAxWEYnoN6Ac4dFyjJkkDO/daP06mBjJWWgQ8BSLq32vRQ4fgje5CkyZua04LZ/aX
	 TTVeevrFDylpF68fOOemxTTN0WGtk7rtCnduy3FVZEJbF7OZrQxe4snr3G6gKY/MnI
	 s+7/B55c4Yv3RMATghwbKodSwUoyYtsGUprhCamXqf5x2YAkOdpLPgX4T2WCiGpQxi
	 BcCD/Bn0lxQ19FP5p5apjQTLqMjqcXAfDPsyP4TRY5T+SLiyLBvFAExn/W4wAbGSwS
	 TzA1OeMn1qVOg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6D7A76079F;
	Fri,  4 Dec 2026 18:55:45 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id E98292BD
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 18:55:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id CEE8E83A67
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 18:55:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CNh1l4l79ntQ for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 18:55:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0D43783A3E
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::3;
 helo=as8pr04cu009.outbound.protection.outlook.com;
 envelope-from=quentin.schulz@cherry.de; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=cherry.de
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256
 header.s=selector1 header.b=mUYdShWp
Received: from AS8PR04CU009.outbound.protection.outlook.com
 (mail-westeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::3])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0D43783A3E
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 18:55:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cherry.de; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tLR2idNsHrbqRFo+BNIx5tjvGXIDXnRJ3yES6tI6ZPA=;
 b=mUYdShWpZu8rxzN/lymMQm4op7Z+Oxy1SFARnnke4n2104cpgyDE5IF0hMVLk10AY5ADyEFxKh1MG2NGY3mSwkXXso3cpr2yE48H/A8w7KFZpkvv60iZaQwJwF/RZ3CGxWypYg8y9nJwtVyeoTl5dskKRiv8fq+xG7sZqp4WixM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=cherry.de;
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com (2603:10a6:102:4ab::7)
 by GV2PR04MB12608.eurprd04.prod.outlook.com (2603:10a6:150:366::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 18:55:34 +0000
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d]) by PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 18:55:33 +0000
Message-ID: <7e9dec87-ed36-4fee-8b06-4358771573c3@cherry.de>
Date: Fri, 4 Dec 2026 19:55:32 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 10/10] binman: test: do not link OpenSSL engine with libssl
To: Quentin Schulz <foss+uboot@0leil.net>, u-boot@lists.u-boot-project.org,
 Stefan Herbrechtsmeier <stefan.herbrechtsmeier@weidmueller.com>
Cc: David Lechner <dlechner@baylibre.com>,
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, Tom Rini <trini@konsulko.com>,
 =?UTF-8?Q?J=C3=A9r=C3=A9mie_Dautheribes_=28Schneider_Electric=29?=
 <jeremie.dautheribes@bootlin.com>, =?UTF-8?Q?Konrad_Vit=C3=A9?=
 <konrad.vite@cherry.de>, Aristo Chen <aristo.chen@canonical.com>
References: <20261203-binman-test-misc-v1-0-eb7dcb980c12@cherry.de>
 <20261203-binman-test-misc-v1-10-eb7dcb980c12@cherry.de>
Content-Language: en-US
From: Quentin Schulz <quentin.schulz@cherry.de>
In-Reply-To: <20261203-binman-test-misc-v1-10-eb7dcb980c12@cherry.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: VIUP296CA0106.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:800:351::7) To PA3PR04MB11153.eurprd04.prod.outlook.com
 (2603:10a6:102:4ab::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PA3PR04MB11153:EE_|GV2PR04MB12608:EE_
X-MS-Office365-Filtering-Correlation-Id: 73773122-e7fd-40e1-37b7-08df52382cae
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|10070799003|18002099003|22082099003|261021123027099003|56012099006|10067099003|261026121527099003|261026140227099003|261028144727099003|261021121427099003|261022075727099003|261022105027099003|261102123227099003|261009221227099003|261009223027099003|261009221727099003|261009220027099003|261009223327099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: 2FH7pAJfTeYs+7usLQgm+0fITbXS0EmHCqymBUeCXUp267RBA5lQWzmSkOviahfK1eS+iQZzL6CoXOgjOCp9geUQLfLWBS/4u5REnZMorwApgSdlPFWI5Y2/e40ZpmMFcCIVsbgy6mZA73BD3xdYSOAgTgcyYXvV98W3irS02g3Kggc0qrcjy9ASZ1nKGs880MrMUDQ0w+yPf/QxHgMZXjoA3AqlNLIwZKCmRjElFhSiXCJz5w34ZgDTd/UubtyHr8wla9W98w+k/yoGeXyb69blWvI4wgYVWc7PTslc6fc45l1ePacWeM/DdADs0Xy473yhQpLipXPVNXgp9FhJL13aYfXs56FKNAoiNISGvBxYcK9VdT3wGtkzCR59D9PchNFrbSSBy8bj2lISmV6iJdtbRTFiB4F+C7MfXnWx6nHGWwBmh+3Tx7hUVjUhHf3xLoSNrmO1zjaLNk1Qm8/WZjjypHc8jXLaskSx4p+dB6zDd2UfLiBbwHtzpIex7sC44ZpJsu2cCMrQRCaZEMkg3g0QX6xZMT/s2oDpeOCJc7L3LRdcipMFGhvxi7P1I1253S8DsOD0QEHrT+bRcrpkzRq+JyoIfwo+Tpu0//Glo3vSF9yCPUNb2dFVNuMiSJn1+49eqRICC33jMCG+t4Exq8NB5O+XimIowBno1rJXxJk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PA3PR04MB11153.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(10070799003)(18002099003)(22082099003)(261021123027099003)(56012099006)(10067099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021121427099003)(261022075727099003)(261022105027099003)(261102123227099003)(261009221227099003)(261009223027099003)(261009221727099003)(261009220027099003)(261009223327099003)(4143699003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?T0pRYnduQWpOYkhDYmpVbGNiekRlR2RSVW9OcHB3Sk85WkJraXdjclhYT2xz?=
 =?utf-8?B?aUtuN0ZsM3VOcDYwdkl1VTVvZjRvY0xWMzZMWXRnZjFXNE5oaVppUS9YdWM2?=
 =?utf-8?B?ZG9LbjJkbjlpblVkWVc4Z2hxUmdVbEtxcU9wTUJtR1drUVljcHFiL2dyNk1h?=
 =?utf-8?B?YlpyWXFhUE9tR1FPV09SVGhjc3M2RngzNlUwM29LckJCSDE5VXhLZFJBcTFr?=
 =?utf-8?B?K3pFZm4vZ1FlUWZaWHRjMisxbk9xcHVDbXJpYXR2MjBFYlIyQWxhREVDSFgy?=
 =?utf-8?B?TzAwRlI5R3VFcEdueG9tMmM3aGNjN3VnZHh1TXY3NDZLWjNnRk5jT3JjQVYv?=
 =?utf-8?B?MFVCd0RuaHQrRTJmSHIyWG9nQVI5R2tWY3ZmQWp5a0FIVUhjM3BMb2RmVmpm?=
 =?utf-8?B?ODd0Q2lKeWxSRStERkw3RW9DRVBZWGt5VUpSazd4OVFMWGI1elI4MkFnV2Q4?=
 =?utf-8?B?bFltUFRLdEVjMDFKT2VMczZ3TTJLU1N3UTBlcElUK2tCbi8vMDBSTFhObVh3?=
 =?utf-8?B?MGxWLzhEeDI1OGxDbG04VnhHUzVlVlp3NTY1SXgvWGxWc1NyUVIwQk5sZ0U4?=
 =?utf-8?B?WUxHREZobFhxRkEvMnNnV1FRSTNkakVzTHFIeXhkWVZRdU03N2t6UmxzV3Zp?=
 =?utf-8?B?bkZjUTZlblRIUVk3amdaQSt0VFJGUGsrWVFVSFF4N215Wng3YmtiWExuM20r?=
 =?utf-8?B?bXdQL2o1elRHdkx0MGdaQUE0QnNpem02c0Q1eWFPdXp0eWpzL0h4YWJvWVVP?=
 =?utf-8?B?VHpIUU8vUUo2MjZiak03RFlldnlEOCtwY1YvUktPM29NNW1nRGNmUDNOcGNh?=
 =?utf-8?B?ajltZXhmT2tNZ3FqZW9tckptbEIrSzJnR2JsMStHNmdGRWtWWGVjVnRHN2Nw?=
 =?utf-8?B?UDJPalU5VGFqTUt4VUlkUlJ5VVB0VzhzQWFpbkVnaHRGcXBaUFBSQkRQbWEy?=
 =?utf-8?B?SDdXdVdCRzJ2ZkRILy9tUlEwVVZTUFNaekpDOHRQU1Q2K3BQVEdsWEVUQ2hT?=
 =?utf-8?B?eHdFaE96WlBuQ1BFVEdWU21UTFdQTHNSUmtKM1BpMHc0Y2tSdlcvazAvOVcv?=
 =?utf-8?B?SlNMN3dIUTVkUDU0MCtZVHZZaW9mT0dMTE9sRGtCbXZqVVBwZXlJSktKWjAr?=
 =?utf-8?B?TlFOanlkWE9NUFBDWE4xTlJ4dFc4ZXd2WGJoT3kvL1FHRVU5eVR2dU0wUFU2?=
 =?utf-8?B?ZGhtczNQN0M4UkFJY0l1Wi81QThnNE1RZ1kwZTRvYkJ1cSs4Z3BYeTFBUFVm?=
 =?utf-8?B?aUI2NDQ3bytGZEJYSnVIOTFzMTdSMnZMdEM1alpDdTBYaTFUVzdaS2lXOEpu?=
 =?utf-8?B?WS9IalBUVWVPakJJWVIycXFOWE9HL29Td2cwcFd4cHJ0WldjZ2pRbVJsV0pF?=
 =?utf-8?B?TElwUTljbVRqMFBRZWpwekFyMXJyWFFZUDlXUlJXNndiNmR6RFZBR1I3eGJs?=
 =?utf-8?B?dHRGTzJKZ3VobC9LK2J0QWd1ZnpBeVREam5sNzQvbFlXVS8vS2ZnRjRGOFAr?=
 =?utf-8?B?N2t5NTFjSFJCMERDVkdsenJGdisvbldrM1Zrb2dPUkxOdlhTYjRmTkk4U0R5?=
 =?utf-8?B?cGx6QTh2cE9ZUHErNXZVc0hrNkx5YjZKU3pkcVRGU0UzRlNuRW9vUkVudXUv?=
 =?utf-8?B?bmlNRGE3eFB1M1FRdVVZekQ4dlM5Y05IYXQ0MmxEM2hNcTZTdW1tdFNlL1VP?=
 =?utf-8?B?UmZTNlNvMzR5M1k0ZHFLWStuWHVJMTVQMXIwa2lXYUFPT0VyNnliT3J2TEoy?=
 =?utf-8?B?NnZ1SzFFbW1hNXowREpqQ2hLMi9Fc2JaUHRuZERpS1NUcDd3SFh0YmgxUjVM?=
 =?utf-8?B?VG05L3VkQzNQbnJQWWN6RjZ0Nk01ZE02MHNySEJQYW9vNUZTdTdiRW12MUdJ?=
 =?utf-8?B?ekRMc1lkelpmbmRtN1J2MGtaQkllN2VVenc4Sk5JRkhLTzF4Q1psY0JXMlBh?=
 =?utf-8?B?bXNyaUJodXdrUngxUC9ST0oyYlFrOENBU0R4WGErRUx0VjdHelczd3BmQWdF?=
 =?utf-8?B?MUtON1JRcU00TlhxUndYS2lzcHVGVjhwR1ZjQ0tFS0FxWXNaQUdIckt4dXFP?=
 =?utf-8?B?Z2YwOTVOYzBOMzgwbHUyYW5UaW5XTSs0a0VVRXd2bXFTTHBWWUJCd2FoSThR?=
 =?utf-8?B?WjYwRzFlMHhnQTFabGhnVnlCckdCSFArYi9QTTNBRDZKTm91VmhGbm02M2Jw?=
 =?utf-8?B?ekw5ZjhqbEtSRm5TSk9EUkI0enc1N052eHNtMC81UklPOUo4ekxORzdLT0t6?=
 =?utf-8?B?S3VFeDlhRnVDMDUzb1l0RWYwNGRPaTVpUFZmbmxyZUFtWDYwNDJvQkZZV2Nl?=
 =?utf-8?B?TTV5aW45OTBkaHJPVjhGUElGcnlDLzh4R2dHcW01S1N3UzZiY0VoRktxTzkz?=
 =?utf-8?Q?flJ8jTQHxUG6So9CHcWbvlCJFKNqAMB6/QMZCC2y6bTOc?=
X-MS-Exchange-AntiSpam-MessageData-1: DpyNEt9ynLlN7RauaeKWQSbaxHzmuywcnKI=
X-OriginatorOrg: cherry.de
X-MS-Exchange-CrossTenant-Network-Message-Id: 73773122-e7fd-40e1-37b7-08df52382cae
X-MS-Exchange-CrossTenant-AuthSource: PA3PR04MB11153.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 18:55:33.3656 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5e0e1b52-21b5-4e7b-83bb-514ec460677e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: toUNMCT/i2kgb2OMameQVmd6rIOZTcpJgtVo/Gk4OYidt6nfc1XqnQyWJQwNcMkvbHqSBkrcSNwbq1/HZtJ7836/WCXItwkpAi9pJgS3LpE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR04MB12608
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



On 12/3/26 3:03 PM, Quentin Schulz wrote:
> From: Konrad Vité <konrad.vite@cherry.de>
> 
> The engine does not use libssl, so do not link it.
> 
> Signed-off-by: Konrad Vité <konrad.vite@cherry.de>
> [rebased after the openssl-engine-supported check commit]
> Signed-off-by: Quentin Schulz <quentin.schulz@cherry.de>
> ---
>   tools/binman/test/Makefile | 8 ++++----
>   1 file changed, 4 insertions(+), 4 deletions(-)
> 
> diff --git a/tools/binman/test/Makefile b/tools/binman/test/Makefile
> index 81a303ad2434..52e50e3a633f 100644
> --- a/tools/binman/test/Makefile
> +++ b/tools/binman/test/Makefile
> @@ -93,10 +93,10 @@ openssl-engine-supported: $(SRC)openssl-engine-supported.c
>   	$(CC) -fPIC -o $@ $<
>   
>   dummy-rsa-engine.so: $(SRC)fit/dummy-rsa-engine.c openssl-engine-supported
> -	if ./openssl-engine-supported; then			\
> -		$(CC) -fPIC -shared -lcrypto -lssl -o $@ $<;	\
> -	else							\
> -		touch $@;					\
> +	if ./openssl-engine-supported; then		\
> +		$(CC) -fPIC -shared -lcrypto -o $@ $<;	\
> +	else						\
> +		touch $@;				\
>   	fi
>   

With the v2 for the OpenSSL engine series, this won't apply anymore. I'm 
giving this a week before I send a v2, to wait for feedback on the 
OpenSSL engine series before respinning this one here.

Cheers,
Quentin

>   clean:
> 

