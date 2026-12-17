Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37A42606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 17:06:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=L/gFYFkx;
	dkim=pass (1024-bit key, unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256 header.s=selector1 header.b=mgyl+XLJ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 09EFE8212D;
	Thu, 17 Dec 2026 17:06:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vHYDyjt3qVJu; Thu, 17 Dec 2026 17:06:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5933482154
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797527208;
	b=Fn2bm12Os86YSJUgwW0vLR6MDqK+ivV9Z3q4f48iqsuU8uwVFQ69CCvxyVQ+0s6PxBIp
	 Lv60LZVp59nXJR9BCF7cTl1Yr31vXKPIQmAVlrY7hBg5JZHw8/vRZW3VKqfYoUHTyHKBR
	 XJj5HZ9fB99xuUvy8TtGWcB42z6QCqleL6KgcbU29Bq7ExkizPyit2qQhjYsajnEvOkLn
	 pEmcOa8Boz+4j3lHjdOCXChk4lZzstbxl9SBvvTDCoJcD6JtH/NilaRHeONKu93Ezcck7
	 KU+W4LUX6TO4twaXiftD5/DPj/yj/uRyrhBQVw5gNa2dLgVNP+eGZXix+qZmGk453Gw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797527208;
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
	bh=nX7yajCzHza92iupEx61ZknzwigLpX6SUocXcgC+a88=;
	b=J/rTuxdbLU/J9D6N0oZCNmpzaVR6K9m9WLlP5l2qdWWUXJvpaAbRCTm9HHVPA3G69bH2
	 bavWDRbOlKt5BnXHvvpsXT1x4qimjMOgCnjIHC0QNxnCNqLBSDtt+8t4LCR8HCoZAxkmQ
	 o//5N22siNzlLSU14AGaWId17KbcPcUrNYKLv1cbRFSP/4jgGVZVhLGNZaaKqSoZWUdMC
	 hpvLZAfAt/HvBOIjgb+fg4Bl854IhcCd2m36k/0etSrIAGDAUaKeRbbxgpnpPWnO7sM8i
	 cg0KFx7SxXrVCuEuna/JkMlvZfpSmdKoPCt19lii1ckoo1l3BfOLuLsCEVDvjTvqFrA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=cherry.de;
	dkim=pass header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256 header.s=selector1 header.b=mgyl+XLJ;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797527208;
	bh=nX7yajCzHza92iupEx61ZknzwigLpX6SUocXcgC+a88=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=L/gFYFkxS2a648+/PXij81jL9M/O/TPVY/+Dw7o7btTs8vi+Z51H2lbj/wZ0NgLLE
	 NDnkIVDh/v4flZTpOxoSjFm46DnQ88LmL3AeX/szVUNGX/6uPMjaMMhNgTCgE02qP/
	 tJ/Qw1d3eXu/nUZ8lb5l1YJff7So1V3uAW0mWZJUgIHbNKRSSaX3Pm3ZPhFdGss616
	 bAm7B4FgbhS71w822kf68g3mo20+fyFuef8q5WCxWBk3+Vg8KRm8x1c3bApbsxT+3U
	 G4EJuhkoAa76gNDyN6Z1D254+SLFtLr9646DS9sdkZf96ceCvn6ZG+jEQe2qWMApb1
	 m1dRqwJ7H/c+Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5933482154;
	Thu, 17 Dec 2026 17:06:48 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id E5465E5C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 17:06:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id CAAD782154
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 17:06:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0Tt4FyZ0hT-Q for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 17:06:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org AFB548212D
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::6"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::6;
 helo=am0pr02cu008.outbound.protection.outlook.com;
 envelope-from=quentin.schulz@cherry.de; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=cherry.de
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256
 header.s=selector1 header.b=mgyl+XLJ
Received: from AM0PR02CU008.outbound.protection.outlook.com
 (mail-westeuropeazlp170130006.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::6])
 by smtp1.osuosl.org (Postfix) with ESMTPS id AFB548212D
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 17:06:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cherry.de; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nX7yajCzHza92iupEx61ZknzwigLpX6SUocXcgC+a88=;
 b=mgyl+XLJEVkdS6LYED3SjXQ/Th6appnpZ8TmDUAkEFSYxsmmhRF5Jh+4OgsMgRLDgMCCnsU5dhl5EwgmfQ+pe6+uqvs264xy4aphxWl7E0ATuCu/FFTYHbDKno+SJbm2e+c7ZokaeX62i0ul1kocQJMjHATx/PCMK7rGChLpg4c=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=cherry.de;
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com (2603:10a6:102:4ab::7)
 by PAXPR04MB8525.eurprd04.prod.outlook.com with HTTP via P2P;
 Thu, 17 Dec 2026 17:06:40 +0000
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d]) by PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d%4]) with mapi id 15.21.0731.009; Thu, 17 Dec 2026
 17:06:38 +0000
Message-ID: <02999b19-f0b5-45ba-87d9-a619a98ac1ed@cherry.de>
Date: Thu, 17 Dec 2026 18:06:37 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] dm: button: bind button only if node is enabled
To: Patrice Chotard <patrice.chotard@foss.st.com>,
 u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Theo GOUREAU <theo.goureau-ext@st.com>
References: <20261217-upstream_fix_button-gpio-v1-1-fb7a99d5547b@foss.st.com>
Content-Language: en-US
From: Quentin Schulz <quentin.schulz@cherry.de>
In-Reply-To: <20261217-upstream_fix_button-gpio-v1-1-fb7a99d5547b@foss.st.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: VI1PR01CA0062.eurprd01.prod.exchangelabs.com
 (2603:10a6:803::46) To PA3PR04MB11153.eurprd04.prod.outlook.com
 (2603:10a6:102:4ab::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PA3PR04MB11153:EE_|PAXPR04MB8525:EE_
X-MS-PublicTrafficType: Email
client-request-id: d9fc0518-82c3-4a72-a5b3-e3f7574be317
request-id: aeb97a09-3565-4e31-41c8-08df5c601d2e
X-MS-Office365-Filtering-Correlation-Id: aeb97a09-3565-4e31-41c8-08df5c601d2e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|1800799024|23010399003|11063799006|56012099006|22082099003|18002099003|10067099003|261028144727099003|261009223027099003|261026140227099003|261026121527099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: 85ATqzQah+PnkjYOnBTXY74i9gDqwASsPuPjoEpxk6mNaIWBdwYoZK31wMeHo43VmhAs1O1YDMhsG7hlOHpAPvZK+IQg21smx0Uc1ZHf+2GxT9/fsDjSd/JQtLoDaEFy5F0vx6mFOE8T1YHw6wgaJt9pBI5wQGZ3kKFuSaGvIy+bHq00x4RSNZ2Vs356DLIkDhORHb2b7/y4EjJ930JN9Xxd+wPfMuKfyLX3Q13njx/jjiZMkvj0NKJtLUx5Nke/uFUH6KVMP8ucApFJgg1MSyC1qlPag+nrkRF76iXY56Ve9hyw6gOsd6IxatN/+yHIpBQWbxHeZ6x9K8gJnS3BcJS4+YAjjmZf44AJ+7sK7Rr9A0bchvJ6INPdE9midoSDMG6K+6NmgMPf96nYZHWG+a8fTd1BTe7bIu5lCK8iT30fEn6gsvgJY6PPgLJqZ7QT79WDPaQR/83uKXFq7n8Q10VDYmFboaFJyyLnvbrf5FT7AkEAF+jBo1MQUX8+SdNWClMg/zWtZ4PcFsFfBc4VaHqwTAWV+uYtVidMgtRWvsW5dmpr/218Xog+s0CvFCSYSTCoSit4oPEP/R2PNmqsDXgugLr8xnBAVi8oDBXIoa9DYMsdbIbOs5rgo8v9p7NqJkRxCxnvHipXn11k+dKKOZ1N+/SRv4koYBeXNzehdP4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(11063799006)(56012099006)(22082099003)(18002099003)(10067099003)(261028144727099003)(261009223027099003)(261026140227099003)(261026121527099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ajJFVWR1WWZTeEU1Qmd3K2hnaDUxa1pGRGNyUEp0dEFpa0loOGplaW8xeXNt?=
 =?utf-8?B?RHRmZG1BU2pXSi9MYXpqaDZsdElSaDZqcldTTnhPUi85ZS9zd09ibFk0SVVM?=
 =?utf-8?B?a3ZGU2lwYncxUW1XZlpPL3BpSlFuUElmSGRhTEtMTll4MWMvQ2ZDZUhrcHdh?=
 =?utf-8?B?aUNKM2ovS3A0M1BuQXM1REhrVWkyU0pySnN1YjNVNWlSUDMrbVVha3c0WXZP?=
 =?utf-8?B?b01YVDgxcnFHWEM5SFZrdUlzbGU2WnFJbVhOVml2YUpRY0lkNlpxemxlSWtl?=
 =?utf-8?B?MzZJTU1QbEw4ZEwzcHU3SEE2amlidGNaRFl1bCt5Y2JBMnVpN0Y4NlJVWFZo?=
 =?utf-8?B?cW5lZEIycjhVRUlLMitLSzUxVXdsSURKL0FKMmhlS2t1UnpiYXF6STZEaVl3?=
 =?utf-8?B?eFVYM1M5UzJ3Nlh4ckQ1SzdrZGMrdDRlWmZTVzdQZTNyYjNFb0N4cnlwMksz?=
 =?utf-8?B?UnpTaTJzZjZTZGp0K3E1NkFxZ1gyQVdCTjFCS1pOZlFaK2NEOTRsWitQR0ZS?=
 =?utf-8?B?R3doemE0TlVVYXBHRHVnQWprd2VLd24xdzlGLzZYL2J0N1dhQzZEYmx6WTBI?=
 =?utf-8?B?dllMME9GdUVqbzQ5aU13dHhPV29RMDZva0dwNDJydUtGVFBzUnhWSWZSQ0lz?=
 =?utf-8?B?NlYzaVVoaVFDSGVYSUdhS3EyWkxOb1FSRFNzWCtIemNQWkJuOCtFWkJ3Z2wv?=
 =?utf-8?B?THdxeVB4M1JZZmgrcUxjeUoxV05GeWhoVXd6bjAxa3lYMHVDTUNkYkFsSEtI?=
 =?utf-8?B?VnlxekI5YStPRE13UjZ4bjRob0ZnTzJmZjhIMmVNUkFnenN6bzNmNnRPeHVV?=
 =?utf-8?B?RDVoZWxMOFhKVEhGc3B0U0dxalg3cGNMS21vcjhMcFVjOU9iTW1xektCS0F5?=
 =?utf-8?B?OWdwQm5QaUdwaTVkSzRBbGlQaTVlbGpmdW85WG1OTlJLU0Z3Qjd1NDZ2T2gy?=
 =?utf-8?B?RnZscE1vWlN6SHNpUk5ocit3YW9IMUVCbHU3ZWFXakFHczR1TE1UWDU4UE40?=
 =?utf-8?B?WVJVMWZueDR3MVRxU3NpNTdqSTljVjF5cE1QQnVXeFpmSGJ1ZE9XK1JLcFZ4?=
 =?utf-8?B?TWdYU2VaSXpCVFF0YVgxc0ZkdzROYXBOeStZRlBlYkVCWC9NT2F0K25SeU4r?=
 =?utf-8?B?ZW92b3kveTc3SUJQMmRhTUJXRkN1UWpRdGQzdEVlRzhVMVlnWFZqMG92YmFQ?=
 =?utf-8?B?R0hRVm1ETUt6dkVaVXI1RWVhRldueG1TRDNyZ1p5RjhOTXdaeXFmWnlNSUVH?=
 =?utf-8?B?MWNTckl1UzduK20wUVhYVkszUWFrdVU3K001b1NXMVArYVhEUHBNdEhHbmFk?=
 =?utf-8?B?dzNXREhoNTVucVM3Y1hZMzd1Y21MVWQvSVNOR3AxM3pEMWlaUDFOMTVLUGRW?=
 =?utf-8?B?S3l4SGVxcWV3VjJORnZZcG1ndDdEMDdtNHZTK0lVeTUvcWpkbEtjbmVaYlJk?=
 =?utf-8?B?WVZFYTlvM1FaUk5DN2ZKaW5JV05zMVBiaTlPN1FWZkRmSUViRWQrbHp0NEVh?=
 =?utf-8?B?OFhUeGJnT1o2LzI5bTRtZGo3MjROQXpyY05BUm1WemNBRG9JT25ORTlOdnJW?=
 =?utf-8?B?R01ZQ01JdnR1MmtKYzE1bEttRSszN3hoOHYvb3g5MHc0Mk0ramJnQXFYTXNO?=
 =?utf-8?B?clF5bnZMVDdtdk9Oai8raG5nQTVualBRd25kNnZDOGIzcE1uMWZjNTJhOFVD?=
 =?utf-8?B?a1FPRzd0cklXTFl3S21STjhyb2FHZ1VFRVM2VmNQSURJejhna0k2c01Jb1BE?=
 =?utf-8?B?VHZVU1dOeEdJS1Y1NEhETTFXTVl3NExCQ1ArNThURUl0KzRHVEFwSS80SVk0?=
 =?utf-8?B?WjJNdHlObmJnRTRYYWs1THZEcElJcXNYVWdVRzNTcWZmWXBLekQwODZ3UnZV?=
 =?utf-8?B?UzQ0dUlFUFUvdy9jRmNJWHZHY05XNjRkNHh3dXhPc1cwQVNYbnBmTVNUTmFs?=
 =?utf-8?B?dklLQXBvUmVJYitTRld4S3l1a1gxYXRxZ0NvUDBPQjN0d2V3d0F5aVh3NmFK?=
 =?utf-8?B?TllOb082OFdXY1F5RFdRbFhtL3h2T3BjSHJQRlFwbTZMTTRaSFFIYVAvZEtT?=
 =?utf-8?B?SlJmTHVxS1Q0RUhBWVlsais0Q1RFSGJYdWd5MHQrVHZyWWtONlRNVm9iSUlW?=
 =?utf-8?B?QmJzRnFWNmZ5ZHJyWUx2eW1iT1dpcDBFZStHOEljMzREcEIxbVhwQ3g3SXdZ?=
 =?utf-8?B?bnd3eEpTRWphZUl6MWltQy9GNllLaTJDejAvWlAwZXFheHEyWDBMKy9BeHBS?=
 =?utf-8?B?NFlLRjg3Y0lJY0U5R29KWmZHWit3TjhJRnpXZStKaTY4MnArRUdYc2VManVq?=
 =?utf-8?B?VlJJUm92V3FsRmFyakF4MmQ4Smk0ZU1sRTlnb1BhYXdRdk4wYm93dz09?=
X-OriginatorOrg: cherry.de
X-MS-Exchange-CrossTenant-Network-Message-Id: aeb97a09-3565-4e31-41c8-08df5c601d2e
X-MS-Exchange-CrossTenant-AuthSource: PA3PR04MB11153.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 17:06:38.8405 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5e0e1b52-21b5-4e7b-83bb-514ec460677e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zwhDDCvBIUHpDWF41M3663+lH0Nt+AeaaOeDNGK6QO/IdTXBndkt9b8qb+A/sHEQgu9NteoS+rC1x6zdk8yG3opRgwohHslA61EhWVbnktE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB8525
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Patrice,

On 12/17/26 5:56 PM, Patrice Chotard wrote:
> From: Theo GOUREAU <theo.goureau-ext@st.com>
> 
> Check the 'status' property of GPIO buttons in the device tree. If the
> status is present and not 'okay', the GPIO button will not be bound.
> 

The Linux kernel has a for_each_available_child_of_node() macros that 
does this automatically, should we have an equivalent 
dev_for_each_available_subnode() in U-Boot maybe? I suspect most people 
will want to use the available version and make people aware of the 
downside of not using it.

But this looks fine to me, so:

Reviewed-by: Quentin Schulz <quentin.schulz@cherry.de>

Thanks!
Quentin
