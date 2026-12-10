Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A575606A33A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 20:58:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=yOupZu/3;
	dkim=pass (1024-bit key, unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256 header.s=selector1 header.b=NB8LT/7T
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B958240BD2;
	Thu, 10 Dec 2026 20:58:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0nYyeYo7shl4; Thu, 10 Dec 2026 20:58:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D550D40BB6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796936323;
	b=HTsV47aDDQl/6hS4Bixq6/6FgUiJN8qSZvpEhbHuji7FpccsvCXPzdRHc7BWgETb4CgQ
	 xzEENDclaVXa9Dk+2IFF3Lt8pJYpSWXyzVTJWn+8QeHLpdg21CXwKeq1WMRZF/hWPZklH
	 Y85r25aoUXx23EtJzyjEC5GS8VLJZTFRASg3yMpxckHDdNMlbl942BWvFzfgSY2s7Pija
	 1pVHqsRHOcViQhR1SN5qEbS8xXUDH83Ncd0BKuj5TN8GQyC19KSKolT35oeu8H85rKtEy
	 7XQEUgrFNERo1y772l826mq7ubs/pLmJrQcMGWW70kdgevEzuHSOOIbgdMSfWmIKVSg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796936323;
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
	bh=o0zg5Nk+71gF1a0xfMOPVSzVI/vGU7bDtUI/H42KJVQ=;
	b=sFzYZ7qHMrYQoF7kT09fHZ1WbnJq9X1HrmIFD5ife0wrZly5iyK/xC3/wg097jCuVkP4
	 O2g6BlndKroO50F9BXwHY+bpjHYx3D9Q0cC1+Ug0wE90VLHuHGcoaMh32MPIYz3srBL98
	 4reMIUYhfQ9o6+WuEUxZqQvawl5Iq0wfHA4pbuPMpw5sdNQutl/zBsOgdHAlU+awfQ4Hz
	 AMD94VtQpekCJXbJaAmC2sBT5DecVVgfwMTi08531Qg3yogVLfvsvhEBLKzmWI05OWV9D
	 nQH6XLgXcuu6EtnhQRtsDa92aYP/0lWu/Pb5uPiMTOBmdngU8ejMqGQ4a5Pw8F6pIzw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796936323;
	bh=o0zg5Nk+71gF1a0xfMOPVSzVI/vGU7bDtUI/H42KJVQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=yOupZu/3CyiSM7SQNJv/fKyxGTkFN+QQK03+WNPsbZtcgKq0yAFzXrBKEk9pPjity
	 pn0pxpIakEvPD/sUGnPWkVyNn12SDf2vkPwX76FS18lhgD1ILEhqW6Ynt48s1m4l8e
	 QKWmqGcJ+8wVI1YyHqMy+P2EOQ5zuM/GxgHzKWDs1meqMbdUmA88jlbN5LXpotthVk
	 7vWnFvUr2h18O0Z1KZ1PdxJADP8ZgJ7EmpwXpWOjNVjAkx92Z/DKjsb9Y4tWMik7fZ
	 t3x6GcBk5+eQ7ELrYVsvJeoUzgjC+Wds5J82yLOuhje3minHYjZrjHCFTETj8RACBc
	 5cBhmwSRpjeSQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D550D40BB6;
	Thu, 10 Dec 2026 20:58:42 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 6789C364
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 20:58:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4DF1360B44
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 20:58:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hqYolaZ5_FD8 for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 20:58:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3431C60B27
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c207::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c207::3;
 helo=mrwpr03cu001.outbound.protection.outlook.com;
 envelope-from=quentin.schulz@cherry.de; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=cherry.de
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256
 header.s=selector1 header.b=NB8LT/7T
Received: from MRWPR03CU001.outbound.protection.outlook.com
 (mail-francesouthazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c207::3])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3431C60B27
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 20:58:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cherry.de; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=o0zg5Nk+71gF1a0xfMOPVSzVI/vGU7bDtUI/H42KJVQ=;
 b=NB8LT/7Tt7WbXAdl3EnHXY2c7msI7C8Hq9Q51DF0X94YU3Usz/cmYKnp7olUWyiWPLAaSYgVxEY7473XXJ51SQY4zvxQyMOT3BaHtioZN7xnd+pyB5DS0UFDTPqlHqmIvaOLJHPa0G/qXNDwpYIXA4Wkc0GVVJ4qzoMfxZXfMe8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=cherry.de;
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com (2603:10a6:102:4ab::7)
 by PAWPR04MB9864.eurprd04.prod.outlook.com with HTTP via P2P;
 Thu, 10 Dec 2026 20:58:33 +0000
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d]) by PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d%5]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 20:58:33 +0000
Message-ID: <0b346179-8a96-49a2-bdd7-0dcd7aec7dc5@cherry.de>
Date: Thu, 10 Dec 2026 21:58:32 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/4] buildman: read the commit list without patman
To: Guillaume La Roque <glaroque@baylibre.com>, u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Michal Simek <michal.simek@amd.com>,
 Alper Nebi Yasak <alpernebiyasak@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>, Moteen Shah <m-shah@ti.com>,
 Anshul Dalal <anshuld@ti.com>, Alexey Charkov <alchark@flipper.net>,
 Johan Jonker <jbx6244@gmail.com>, Neil Armstrong
 <neil.armstrong@linaro.org>, Peter Robinson <pbrobinson@gmail.com>
References: <20261210-remove-patman-v1-0-d1be3b14b16d@baylibre.com>
 <20261210-remove-patman-v1-2-d1be3b14b16d@baylibre.com>
Content-Language: en-US
From: Quentin Schulz <quentin.schulz@cherry.de>
In-Reply-To: <20261210-remove-patman-v1-2-d1be3b14b16d@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0371.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:f8::7) To PA3PR04MB11153.eurprd04.prod.outlook.com
 (2603:10a6:102:4ab::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PA3PR04MB11153:EE_|PAWPR04MB9864:EE_
X-MS-PublicTrafficType: Email
client-request-id: 6d6e458f-37ff-405f-b8c1-be70017140bd
request-id: 65c44635-6611-4d1b-1005-08df57005a49
X-MS-Office365-Filtering-Correlation-Id: 65c44635-6611-4d1b-1005-08df57005a49
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|23010399003|366016|7416014|376014|1800799024|4143699003|11063799006|261009223027099003|6133799003|3023799007|22082099003|18002099003|261026140227099003|56012099006|261102123227099003|10067099003|261026121527099003|261021121427099003|261028144727099003|261022105027099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: LS87JPd+HqDMaiSrYoutnaqGAplkR+T4+7RLvoFYwqPyaHA2wjMie/566dfrZ/UHXi9U/t1AzxbnnKYYcyHxf+yIVOtej5iucfKewhbZE+4FIDinf+rE9Ng4orv4ZtsYdnroMJDv6hCNJ0ZdrOaXRMzEM6BvIA9gwDD5brm4uDZNO6UFAByPpIgSIWiW2jTLTpfDW77Ge+D0uHCgEp1LaYfsxfi9d1irRWtYpe5EIXy7V4r3Die/NY7LT/CxOztim5PDZTaD4CP96js64DlXqLJZouFKZ08BqUVDyy81mpOGfO4oYiTBQkBWmQWLpE+ln2vcfDrooPdotXwcfJxGmqqPUk71+qX95l8r4w8LwO3lrwj2/qHI9yRN87YW1yNvCZXxSjskZsidhLTS5/mcTZA5Tkc0xbE063HI5d8UIztybYSEf2r5qo4/wuDzsXHorMRBLoXIn3tMCaJ1GAPSIKLsj8aGdeZUBPVw41I2lEiaHDCCVdQUJxZxrPQgHBLTP/EqF7ECVaMnWa9xt9QMvJAElxUyKpta31RkfF6VxNmnjZzKdjJTxfwhjaoe6azTlbkGXYShIbdQl5Isbg96ON7vLqLEQwpJO0Q3f8UXlDHrvutwi/c2WM8B2DTgzkHvYJFmb0cubEmfAUfIaQnev9NOJKuflWacUj34IwI63Jg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(23010399003)(366016)(7416014)(376014)(1800799024)(4143699003)(11063799006)(261009223027099003)(6133799003)(3023799007)(22082099003)(18002099003)(261026140227099003)(56012099006)(261102123227099003)(10067099003)(261026121527099003)(261021121427099003)(261028144727099003)(261022105027099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?L0cxSDRZZDZDdFVlRVpBOU1MdVlLb3RSaE0zYlkwTmJRQlgwNjRadFpEanZS?=
 =?utf-8?B?MlJJMUE1VmFEK1R1OWt2OEhDRDFuc05qOFJZOFdWN2JxWmVzTGVNVy95QTc0?=
 =?utf-8?B?MEtqbmkyRHlybVZiKzJiREtpTzkvWTBxY3RDUXlpZUswaTBRNzluajdkOXN0?=
 =?utf-8?B?Um43T2Y0T0pQdi8zQWVkZjJXblpYRVFMWnBqbFczOStwb0dwL0NRa1dWS0VI?=
 =?utf-8?B?NzlNaFZnSzFmakFoa2ozMWNuVWFVamY3ejRmMXVhMlpLdDFFR1hCR0VVbnJN?=
 =?utf-8?B?M1kzL3N6SDBrMEp1a05rQnZyNU5xQWhwa0tENjFkazhrb1c0N1ordUhzNDU0?=
 =?utf-8?B?NXdJVUVaUDhZUy9jcllneThhV1g5cTFtY25QejNpVjB0SUtrUW9GVWwwdldl?=
 =?utf-8?B?R0ZiRzUzSHN1YW1rd25MOWNlMUFKNHhGcUE5VzFDQU9VUnRBbDFHL0owcHZG?=
 =?utf-8?B?STd4NjdtTDBOa25UK1RuT1VVWEpFZVE0bXRyei8yY2FGTjcrbmNuTldkL3Ba?=
 =?utf-8?B?TEpOSzl4UldhdGNNaVZYcUJOSk5IV2FONmRlUlJuUis2WHVudlMwdmc3bi80?=
 =?utf-8?B?d1RUQ3IzeG5tdkE2Y01JNnNBUG0vTXMxVTlmMDViU3A4T1V1cVZ5TWFacmV3?=
 =?utf-8?B?amIra0JxVlZPSWcyNkZPQ2NIcjhUS2h2d2FiSEMrMnJacm03Sml5OTIyQWlD?=
 =?utf-8?B?dzFyNHBiOUdueUx3NGo1UWxrbHVCbGJzWGRMWFBPSHdnbVprZ3FMMy85N2J6?=
 =?utf-8?B?d3FtbHVWamNRZ3p1SlNkOVIzaldJM2E4YTNQSVEvMXhDV0k2UkwxSDNWSWR5?=
 =?utf-8?B?Nm95L2lKc1BFc01nbHVhbmlEbnNMd2NnMEg0ZGhTNzFsRzZXZEZkZmhhOFps?=
 =?utf-8?B?K3RoN2F1d1NRdUdGczN0ZVpteFRQdk14cWZFT3AvSUtVMkVNMDhlUHVHblY3?=
 =?utf-8?B?bUFWUXhrK0Q4dGJaWVcvQUpkZlppVkxXUWFsNXFUK0hnU0JpQ0Q1RlhQTXph?=
 =?utf-8?B?ZkdmS1VBeTlQdzBGclVGU08veVhQbWJJMjJHNHFNV1RCYXRYdHJzUHBuOXhz?=
 =?utf-8?B?MkdKckg5TXJXeUdFL0hrTE56eEJXYWRYK1N0NUV2cjI4YlQ5eUJTR3ZiRlVq?=
 =?utf-8?B?N2FOVHVYdllYYlg5Ylp2MzY2T3QwUFhQVkErSHhzYjJ2UXVteTN2a0lxMy9o?=
 =?utf-8?B?TkhSSmxldlZ1a2JrQUN5YnhJWDNGV1RQQzQ4UzFYTXNSSy9INEhUT3AxZWpN?=
 =?utf-8?B?OHhSakVMUVpoeFhLZUxYYjdZR3BndHhzaHdlRHBzVmYrQlk2YVZUcjNtQWlQ?=
 =?utf-8?B?QmhxRGhscktkNGJBenRuTzdHS1lUNUZNRDNaSDBhbk5Vc0FwdHo4ZTZlVEcz?=
 =?utf-8?B?UFcySDlrajlJcm9aQXQ4akI2QU1Odkp4TzZOUWdCOTNaSzBvUzVDaitDLzhY?=
 =?utf-8?B?dUlnVmxvbGtSdjVmYlA2VmFCbXliRlE5SVB6UVF4cGphVEhncjhFdndHZjUv?=
 =?utf-8?B?ZENHMk1FVjRZWmNKbHZxbG1GbUtwQlBUSWdpYkFzNEdUMWF3VitZRktJcDBJ?=
 =?utf-8?B?eGpUWTJySzlxYjdnNDFkZTAvTTkxeW1Xc3FsaExTQ0I0QXAxb2tmWWUxbUtN?=
 =?utf-8?B?U2doWW5RdHIzRWJaTlhhdlRZcEhrMVlJNW55L1ZpTzhPRVVGenIrMEE5c08x?=
 =?utf-8?B?S3U1amtPQ3NicXFDTGJGcCs2dEcxZVA5UE44UU55aWNsdzJCUG1pdmtPWisx?=
 =?utf-8?B?cjVNb3UrcTZXMm10MkZYODZiaTZTQ0V2NVd1QjVCTjhRQ2Y3d1AxS2tveU4r?=
 =?utf-8?B?MVJnTC9pZEs4YjZleW1zSHRvNjVXRHdrdW5ySDBrd1ZxTnBMQXpaaFNCTmZG?=
 =?utf-8?B?SlJrQWRBWjJZV2d3V1VkK3hwTlFBNFBvVVZOd29XQ0RXdGxyYXJ6azlGQnlB?=
 =?utf-8?B?Y2pibU1sazlPRWhKaVRndkRLQjdqTW9rbEkxSlVJNm1xcm1HYjQ0RWR4ZlEv?=
 =?utf-8?B?WERrY2hZSVhPKzgzRnNFRTNsM05veFByNkZYNlRjN1ZRSy92WDB4RnpYMTJ3?=
 =?utf-8?B?OElpd1FhTjZ1eXZONXBLS0dnZXJtWE9ySDh6eEhvRUZTVTR5d1IvUE9hT1dv?=
 =?utf-8?B?a0xTNGtCZDhBdWtZdGhsQU1BTXJUdEtIMnlMRG1oMCtZTkVRdkJzbzFLSFJr?=
 =?utf-8?B?Ui95VDcyL2VVNVdrU3MwT0dYbXUwYkFMeVJMME1DcnZJN1hWK2twbDcwNGd2?=
 =?utf-8?B?NllKNEpySDRCWjNkSzZjVEJwTXlvTG9hQTE5RU0wenUwc0FWTE5RUjR3aFhi?=
 =?utf-8?B?UXI0Q1Jmb216anhOR09uU1ZYN3AzTm40bGtma3puZHF0eXNWSTk4aWRBZGdB?=
 =?utf-8?Q?xbUJjYobYC0RuUYoKijt6VRIeNhbW0mUlYtUYTa0NC8Xa?=
X-MS-Exchange-AntiSpam-MessageData-1: LP07TZjfFuYE9dy6X9zRh/mfZSWRqwcPCwc=
X-OriginatorOrg: cherry.de
X-MS-Exchange-CrossTenant-Network-Message-Id: 65c44635-6611-4d1b-1005-08df57005a49
X-MS-Exchange-CrossTenant-AuthSource: PA3PR04MB11153.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 20:58:33.7272 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5e0e1b52-21b5-4e7b-83bb-514ec460677e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bz3E+O78TmUEa/+fgAx05/JP88IRjrsbTGCb3LtVwH+EnxSBiOoDDKhkX4shSM0YmNw4302swDFHyydHvAi5tG3mAQzVqJ5L9ry92EtRBTg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR04MB9864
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

Hi Guillaume,

On 12/10/26 2:40 PM, Guillaume La Roque wrote:
> buildman only needs the hash and subject of each commit, but runs
> patman's commit parser to get them. Ask git for '%H %s' instead, so
> that buildman no longer needs tools/patman or patch-manager.
> 
> Pass --no-show-signature to keep gpg output out of the list when
> log.showSignature is set.
> 

question: is there a scenario in which we *want* it?

Otherwise, simply add it to the default arguments in log_cmd?

> Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
> ---
>   tools/buildman/control.py     |  92 +++++++++++++++++-------------
>   tools/buildman/func_test.py   | 129 +++++-------------------------------------
>   tools/buildman/pyproject.toml |   3 +-
>   tools/buildman/test.py        | 108 +++++++++++++++++++++++++++++++++--
>   4 files changed, 173 insertions(+), 159 deletions(-)
> 
> diff --git a/tools/buildman/control.py b/tools/buildman/control.py
> index d8f64833c496..dc359f723d27 100644
> --- a/tools/buildman/control.py
> +++ b/tools/buildman/control.py
> @@ -7,6 +7,7 @@
>   This holds the main control logic for buildman, when not running tests.
>   """
>   
> +from dataclasses import dataclass
>   import getpass
>   import multiprocessing
>   import os
> @@ -20,7 +21,6 @@ from buildman import bsettings
>   from buildman import cfgutil
>   from buildman import toolchain
>   from buildman.builder import Builder
> -from patman import patchstream
>   from u_boot_pylib import command
>   from u_boot_pylib import gitutil
>   from u_boot_pylib import terminal
> @@ -86,13 +86,50 @@ def get_action_summary(is_summary, commit_count, selected, threads, jobs):
>               f'{jobs} job{get_plural(jobs)} per thread)')
>       return msg
>   
> +
> +@dataclass
> +class Commit:
> +    """A commit to be built
> +
> +    Attributes:
> +        hash (str): Full commit hash
> +        subject (str): Subject line of the commit
> +        sequence (int): Position of the commit in the list, starting from 0
> +    """
> +    hash: str
> +    subject: str
> +    sequence: int
> +
> +
> +def get_commits(branch, count, git_dir):
> +    """Get the commits to build, oldest first
> +
> +    Args:
> +        branch (str): Name of branch or range to list commits from
> +        count (int): Maximum number of commits to list
> +        git_dir (str): Git directory to use, e.g. './.git'
> +
> +    Returns:
> +        list of Commit: Commits to build
> +    """
> +    cmd = gitutil.log_cmd(branch, git_dir=git_dir, reverse=True, count=count)
> +    # Keep the trailing '--' last
> +    cmd[-1:-1] = ['--no-show-signature', '--format=%H %s']

suggestion: add a format argument to log_cmd

So that we dont' need to do hacks like this one here?

Cheers,
Quentin
