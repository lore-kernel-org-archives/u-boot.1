Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 657F1606A31A
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 18:18:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=vYySYtip;
	dkim=pass (1024-bit key, unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256 header.s=selector1 header.b=crn+0Lhk
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1382A40BB9;
	Fri, 11 Dec 2026 18:18:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pX9oFZAgRx1e; Fri, 11 Dec 2026 18:18:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1478440BBA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797013095;
	b=l3na9mG9N5qhlFnlWQH+eo5e1hgeVpLiYP4qwgwT9WjhitusYmPcJWQEAWjA+24D1sPq
	 QmCTXKv5HyTtExTc/Rcvwh12irBHhhq/SkmUvrPt7UycagAGHbVxmz/HbyfGynpxXpA1k
	 HLCQK4Hkwi/BM9E226jShl1V97RSpIkQOt3BTqAlWl428XeAYUIDNBmFednf1QiGvgxt6
	 9FY+o9VyVdq/XJoA6GVCad6qYOL/tViQV3p4Xqy42jbZ/1KKPlRDvNMXkEwhHvuNguWxK
	 47NsX5KSlNCd19GqVfuYvFnFqhiMgaljN+cf2kX85ZDrl62v5RxIyACstYKr71VOJhg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797013095;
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
	bh=mItpgyiunBzKYda5jX8eaLV5s7v//VJCPf9eDCZ/kuU=;
	b=skBIh33BI06W5h3CKLguhSDZ4uVadRfWuidPZiF7arOT2CaRWKYok8PM/1iho+QagRfW
	 LPHNorK1pRPbUeZ1pYgKh/QtoQ4wpi/BAkoVkXs0zoa2Rlhq5jedC7zcOcPWcK8DutRv/
	 fzGm8BgUVJVGV1YzOMQGWbZYKr+6uXAidYHHPQDyEELB683TJA7U6TPpy5itDC/6bO1Rm
	 KVu1gIM1ODpuvf/5yI2jTDz1+98bGI+AoAcAdlIXGyluERRcHrGSfrrLOkpwSE7UF4134
	 SZzNfpgxi4ejj5XVh1a7hXfpMAwFbOidl/1Iw9Teg2H/+9LCyy1Y8hSbEWO27RUkAdg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797013095;
	bh=mItpgyiunBzKYda5jX8eaLV5s7v//VJCPf9eDCZ/kuU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=vYySYtipQF2olT3TuePiSxExmLj0EvJcvceSyxdj+nLv5OYi1uZ2F/RHC6MP3fpmA
	 zeRSqjIP+cqsyBDsOARKtT6CWXi1LfyuCdWlqnEY/QyEmua+Yk2Lcu35qF84VaC6i9
	 UerVdODDSpuiRIHJ86tr3Cmq98zcxQ/h+5I5lLXxYWPa8wdh6aQT+cZhZLH6v3cn25
	 yBqbrZa9JlBhSpk2fTk8++pUrAdVB05ATPkQ+2DKFXVw4xORrvj0GUBD1WTy6p1BuV
	 wHNATB+CzDWJ8P6aet6I0/GPUHjH351OrkxyWNusnJ5015XF5NVCJTW6kEs2f2W6zw
	 BUw3kMPAtEJkw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1478440BBA;
	Fri, 11 Dec 2026 18:18:15 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id CB67436A;
 Fri, 11 Dec 2026 18:18:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id BDC9560A6F;
 Fri, 11 Dec 2026 18:18:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qDEufqphVD6D; Fri, 11 Dec 2026 18:18:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7551160833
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
 header.s=selector1 header.b=crn+0Lhk
Received: from MRWPR03CU001.outbound.protection.outlook.com
 (mail-francesouthazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c207::3])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7551160833;
 Fri, 11 Dec 2026 18:18:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cherry.de; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mItpgyiunBzKYda5jX8eaLV5s7v//VJCPf9eDCZ/kuU=;
 b=crn+0LhkUp3fIs4f1tdk0QFHS0Du1MO4Tmv7kfhfK9frckUv5b2jFQowNqx2KytDfmo9XZr8o5KYWS3hhVZzA1Jb/1LbfnvVfmBkWv8387VUs0QJzbeAlFlZzSQ9dWfhZi06g2M4226MIocL3fhUz+OV9eP95Qfjp3dG+RkEFRE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=cherry.de;
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com (2603:10a6:102:4ab::7)
 by ZR6PR04MB499631.eurprd04.prod.outlook.com with HTTP via P2P;
 Fri, 11 Dec 2026 18:18:06 +0000
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d]) by PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d%5]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 18:18:05 +0000
Message-ID: <8d424ac1-8386-4793-9815-c2e17fb3efa5@cherry.de>
Date: Fri, 11 Dec 2026 19:18:04 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: List membership regularly disabled
To: Alper Nebi Yasak <alpernebiyasak@gmail.com>,
 u-boot-owner@lists.u-boot-project.org
Cc: u-boot@lists.u-boot-project.org
References: <mailman.102.1796864037.1488.u-boot@lists.u-boot-project.org>
 <df6941d8-3f33-4587-a010-cc3a5319d69c@gmail.com>
Content-Language: en-US
From: Quentin Schulz <quentin.schulz@cherry.de>
In-Reply-To: <df6941d8-3f33-4587-a010-cc3a5319d69c@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: VI0P190CA0017.EURP190.PROD.OUTLOOK.COM
 (2603:10a6:800:29c::28) To PA3PR04MB11153.eurprd04.prod.outlook.com
 (2603:10a6:102:4ab::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PA3PR04MB11153:EE_|ZR6PR04MB499631:EE_
X-MS-PublicTrafficType: Email
client-request-id: 8b5cb1bb-1f55-408e-b31d-f7fc9f16abbb
request-id: 64dd4114-819e-4090-570d-08df57b319f5
X-MS-Office365-Filtering-Correlation-Id: 64dd4114-819e-4090-570d-08df57b319f5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|1800799024|366016|23010399003|376014|56012099006|11063799006|4143699003|22082099003|18002099003|261102123227099003|261026121527099003|261021121427099003|261022105027099003|261022075727099003|261021135927099003|261021123027099003|261028144727099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: 9FaC2a1iSm1WWEjwrBhXLTBpP1LC/Rl99bGZQzDdAhUsDprGylXL4hP3fvRvsYWknLem+x5EeeMmAh93VyajibKpBRjrfLax4r5oWwffHEX6I2FJ/BvuFiCz7M6BveIm7IwrA86zKR9w1LZcbPUHgsSf9EWO5N8U8A26cIS2jK8Ye9tuNikUYk6r+MZxUCHFzqIpBA/0jSKtjuqUFXP5JYxTXY732upHGU6CeIWddsQSUE6u2di+ACOnJEiIyZ5xF6M1bvha/gNcWxn6i1Cj7tvFBL7Y0kH3R4MDKcsl+3FsIQxtLH1CV41+5x7OEQvQD0avibbgNQaaLA4mX7IbQbkQy9TUOJiBViSUritiJzdVOD0rj7RTIf1bExgqYjFnz5iK+5OduZif66J1sDcNc596YjBeSHUVDNOJtHfsiS6RFKxnXc2olaNczfyYIyV7oWlYQEQ1++Eoov6P81vSKmQJUXLKByXVXtMSeoAY0EozHgYKvSPO0WGVBJXggpc3u+okIQTUUlr4eKhtW79cN5VGWkh418I0YBqyWeY1R3TRHOf6Goc1zmbE2CTRKG5WNf0p8KpsTWKVkbJti3GVkQcEefZeu/aGwYGiOotEVUY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(1800799024)(366016)(23010399003)(376014)(56012099006)(11063799006)(4143699003)(22082099003)(18002099003)(261102123227099003)(261026121527099003)(261021121427099003)(261022105027099003)(261022075727099003)(261021135927099003)(261021123027099003)(261028144727099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MkFuVFcyS29BYW51Q0tYeEdzbW96ejQ2dS83NWNtdnFSeXR4eUM2TU9id3NV?=
 =?utf-8?B?cmRBWWlwVnZ5YWVnc0dPNWZzQXo2WmxWRHEvWlV0Q0RtcFd1R3QvSmFUeThL?=
 =?utf-8?B?YnZGTWFvZFhvODB4Qk5yVG5vcUJKOENUYnJ6VitlaDF2SUJSb3diWjhMRDdZ?=
 =?utf-8?B?QzNWN3IyVEl2QVBmcnNDVjRoUjRvc0VDMGgvY1JxUWZ2OGdaNlh1b21KWFQ4?=
 =?utf-8?B?TTZLdzRCMWJaRUlJbU1ZT1pDd3JITXBrWExzOFZpRnN3bklENlZZQkpFS0M2?=
 =?utf-8?B?M1MzOUlUU2Vra1VJRjA2ZEQ5Q3pFcmtMV2diczQ2TGtOT2xBUFZCQm5MUHhO?=
 =?utf-8?B?UE9MeTZGYVVOUVNRRUFTaGdqckhodUgzQ0Q5aHBKR1V5K2QxZ2pHY0tuaDJw?=
 =?utf-8?B?V2dUeUJSRHVWa2UySGpyaTc1TjN5MnBwSm0xaXRSMnIvWi82MUdjSTBUeUdy?=
 =?utf-8?B?THdFMTZtT2pvVk13cHFMM05aZ2FOai9aMHU0Ti82UmJ5TFdSZzdrOFczUHhk?=
 =?utf-8?B?Z1prMXROaWxQZzJvYXNFYVdmS25GNnpqV054eGVQbjRHaHg0RkdOd0g3M3Mx?=
 =?utf-8?B?U0FXU2I3bjVzczZqM1BSdTFPRlpVNS8xcHVMNHo3alg2THVQQUdsSE1Pb2NQ?=
 =?utf-8?B?WTRPRUJINnU3bm5qcHVBSTUwczBrcVQ2QU9CVkZEREszMlNSdm9ONTZVVWxW?=
 =?utf-8?B?RllYUk9qWkhUYlNvbWZ6RFlnY0dTbjd5QVp0Y2VOSlgwSzF2dzhia0J0TmFS?=
 =?utf-8?B?Y1UvNW1YUVNrZlUrZVZyVWlROVJNT1dFNloxR1ZNVnc0ZkJWWVdYcDdpNUE5?=
 =?utf-8?B?elNVb3M3WlBXYUV6QlhQeHVGN2YwZy92L1llUHAwUEtORTV0ekJqY2VsV05J?=
 =?utf-8?B?VnpGcVRoSTZmbUhyNC9ObWp4WDdKZ29HUE9wL3NoOXVobUJ1aU9pK2FNZ244?=
 =?utf-8?B?QlRJQ0wvd0U1VVREcWV5WGhsVFdzOXNUOTRxc1dMaURaaHBSb0F3RUxYNG95?=
 =?utf-8?B?Y3JUU251cVQ4N29KN21IazFmTXBTK0NaRmt6eHo0ZE0zb2FxZkdkRWplQU9x?=
 =?utf-8?B?YXh3S3FTWXVvWU8wREcxSkFRWmRsS0hvODJrNnpDNU9odm9YL3N0Q1lOMHVz?=
 =?utf-8?B?RVRDaUFoRU5hM3R2N2N2L3FXSHdUc1J3Uk5MaTBOdGpDbVlWUW4vVjllYnN4?=
 =?utf-8?B?MDlCVmxHVVlSOUlzYlhkZkZHKzFpSEhpUnJrMS9DREZ0VW01MEp1QktLMVps?=
 =?utf-8?B?SmpiVXhUMjhPTmNlcUlnYk9KMHlyUUduMjJYMndubHZoNWlsVldWK2tDWGl5?=
 =?utf-8?B?SVJKRnFCSVVFOThBOHBocXhkUDFYS0lTT2VWaGFlNUhkN2pTbUloRldsT3Vh?=
 =?utf-8?B?VmcvSmMxL0dRNFRUVVVFdHlCVDJLSnM0aU1FbGpnak93SDlqSGNRSWdDdkQx?=
 =?utf-8?B?Z3Z2ZmFCODJYbkFtQXZzUnpBYWZvWmFBL2FWY2RiSWh0TjF4QzE4RmZxcENL?=
 =?utf-8?B?U2x3ZU5PaEJjNUZwaW5icW9jbWdkdXNXdVhmMGVsZ0YvZExod2FyeGROK0FP?=
 =?utf-8?B?VUNIdXZsVlFzNXo5MG1OeDBkeHhYYk9vN2NoekljY2ZyWksrdkVJWjFQM1NF?=
 =?utf-8?B?VU9XalVCTXhTb1JSWE1oald2WTg4OVUvRjdGQ2o5T1k0WmI1UVpPcEdKRmd2?=
 =?utf-8?B?WjVmbkpFZGRuaDVYejhtQ0pwY3MrWmhCeGNWSmxDeXZkL0tqc0s0WnJreE1U?=
 =?utf-8?B?K0lTL01QamRFcjIvdjNBMmsxN3NHWm0wTEoyTHhQRGFVN0l2TitRSDhHbjNo?=
 =?utf-8?B?TG14aEpOenZNR3gzWmZOSk5WeTNJSUVyd0E4bVlBZzM3ZWR0TFhJT2c3N2NY?=
 =?utf-8?B?QTQrekhrOUtPRnFMUllKRllkVHhycnlSWkw0Tno0R21UQ25XRGxNbSs0UmQy?=
 =?utf-8?B?dzdXMDdWRDlHbHc1M3l4enZLa0djRHBuclNiUExRRVpDMk56V0UxYXRxOHBs?=
 =?utf-8?B?eG83WFZ6ck1IR3VPaitWQmQ0SDVraW9yWnowSzdaNWUvc0hRL1ZXbFE3aFdw?=
 =?utf-8?B?Y1JZWVQyU084SGxzSFBsWnVNbmd3eDdiZFhKMytBV0hwaFFqL0Y1Y0JTZlhZ?=
 =?utf-8?B?VUFSVTdiNmE1VDhYa3NqN2R2a296TXZWQ0RGMjFTZUJSTys4Q3ozNDhwMDJk?=
 =?utf-8?B?YUFCV0dvSmlwbHFwL3lJUmpQYUgyR2owVThKWThQK2p4eWtNY3piakhOWFRZ?=
 =?utf-8?B?NXZTWElLUDMrZ0ZGQU9jVGp5aGFZRUJ2M2I5MldhNWFsMitpVmxjbVRqbjc0?=
 =?utf-8?B?dy92Um5nNHNlMzVCVDY5TzN5K1E5NHlvelBQTExjaDR0UEJsbXQ2WHBHaDRM?=
 =?utf-8?Q?HtsIRpXbKirQ0I5RSSt4/NYKcQMvcD3j3yuUbqyxc8mTM?=
X-MS-Exchange-AntiSpam-MessageData-1: 2w0df8IXeI32DompuoF0XRMsq0kneEFnxC0=
X-OriginatorOrg: cherry.de
X-MS-Exchange-CrossTenant-Network-Message-Id: 64dd4114-819e-4090-570d-08df57b319f5
X-MS-Exchange-CrossTenant-AuthSource: PA3PR04MB11153.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 18:18:05.8360 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5e0e1b52-21b5-4e7b-83bb-514ec460677e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TpX/Sw6JJRnLvfSwB9bctaNykSrbgIKvoUKAVC2v/DZ0upueYQM8h6uczsFROmIQ9E7USEFfiuSUh9D5Hgs0HihSSe80Io/doF/Y+JxvlJ8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZR6PR04MB499631
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alper,

On 12/11/26 6:57 PM, Alper Nebi Yasak wrote:
> Hi,
> 
> I'm regularly getting these e-mails about my U-Boot mailing list
> membership being disabled, like every one or two months.
> 
> On 2026-12-10 03:53 +03:00, u-boot-request@lists.u-boot-project.org wrote:
>> Your membership in the mailing list U-Boot has been disabled due to
>> excessive bounces The last bounce received from you was dated
>> 10-Dec-2026.  You will not get any more messages from this list until
>> you re-enable your membership.  You will receive 6 more reminders like
>> this before your membership in the list is deleted.
>>
>> To re-enable your membership, you can simply respond to this message
>> (leaving the Subject: line intact), or visit the confirmation page at
>>
>> [...]
> 
> I have about ~30 such messages from the denx.de list over the last two
> years, and this is 5th from the u-boot-project.org list. The earlier
> ones actually led me to lose some mails when I was less available
> because I filter list mails to directories per list (and can choose to
> ignore them for mental health reasons), and simply didn't notice my
> membership being dropped due to this.
> 
> Looking at what appears to be Mailman 2.1 docs [1], I think even if
> Gmail bounces one e-mail per day while accepting 100+ that day, the
> bounce score would build up and cause my membership to be disabled.
> Maybe the feature is more harmful than useful for high-volume lists like
> this, consider disabling it? (Or try bounce_info_stale_after = 1 ?)
> 
> I have no control over what Gmail bounces, and can't uproot my life to
> migrate off of it yet, sorry.
> 

This is a known issue in the kernel community as well (and some (many?) 
big name companies actually use GMail just with their own domain), and 
Konstantin from the LF came up with https://korgalore.docs.kernel.org/. 
To quote:

"""
Gmail is notoriously hostile to high-volume technical mailing list 
traffic. It will routinely throttle incoming messages, mark them as 
spam, or just drop them outright based on some unknown internal heuristic.
"""

I have not used it, and the project claims beta state, so just take this 
as it is: me forwarding something I've stumbled upon months ago and 
never used :)

Cheers,
Quentin
