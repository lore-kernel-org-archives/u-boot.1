Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2934C606A32F
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 16:01:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=AUgoZI/8;
	dkim=pass (1024-bit key, unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256 header.s=selector1 header.b=lnwP+d0O
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 03F2140637;
	Wed,  9 Dec 2026 16:01:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 767it_Zmufl2; Wed,  9 Dec 2026 16:01:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org EC97B405A4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796832092;
	b=mUzsmUVqxwOh9Rj0MM3CdLI+IGhI70rS2X5LMxbKYovjz7fpVY7Eaduh2WIJ3xl5+jBH
	 Rao81v1m9EkkZ6sXVsYg72g+cd3i6S1JyB4L2U0QIUbSzwNL2r5X1C+JkuhRuvSrZ1boG
	 SvHs7BZtvhpE5UvUvPzUiYHtwncG1soD5UrT1r2GuV1GK6IImPIpBG/AGZg+Xs/sMt2pr
	 arHP3u3ioBSG4oGDLgHB2wN6poZHCrBHp4hM4S08Ts0DxnDiYaJy1jgJfkHRM90GWtNxt
	 xO+3RH+VlLbOMGIhEnCDbdVJxBFEmsOZwUDoyii0aABvaBCyt12W82jTtrz/N7mPXxQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796832092;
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
	bh=FYTO/UA0leE/TubXtlLPPa5PI5/uV0J2Bw2tCkYlrU0=;
	b=fi4Mbk4qE6KbtI9zDAdORrl4nsOh0Fq+cGvaV5M6CrCZTBCPwVLxe+s+wZVkpVhnxwhK
	 tFW4Rv0hW1dhr8w40z7bhVcmntM095wG8PkdX9d0o0B6P6BJ6ugrMjgXbA/ipFcgAjye7
	 Wf3QunzRZsMxvEkPwAzaaSBmEgI99GVZ3Nm2ejQAwEJcL25srFwVx/4roPkf8O4kQR27k
	 JyFtDOYXjV5R7slhKKu4ZWQhGdBY/KrG+7svQ19veHBZWdC+TNxTbyjooNMMv/UjyFdCo
	 zkbIB+oeySW47FvarXDtZIrg0/9s6QRVkJdUHOSohHcMZE9+bEfUca9xBiMjUQ7Ylyg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796832092;
	bh=FYTO/UA0leE/TubXtlLPPa5PI5/uV0J2Bw2tCkYlrU0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=AUgoZI/8DEVRV692b7bCm0NZqL+U+y6/EEf//jATkydFmqNLuBEwsoOWAssepuFx9
	 t8cObZwWubisZXakeJ3mW3ybWH4IP/nK70+572dwKY32BUR+1rQqTAQkiqow9CgzpD
	 lKxEpsUO1ACeH9tqocolWuN4uCt+aGErjckL64Z61+v0ozp/+MYHpcC+ii7G2QAQyp
	 7X62HkKpWSWAcGucdQZY0sDwwYuhUR/K5thSWcXUI6n0ibvTtTI+A6F5g32KlRTvJ5
	 /zRDlN1Wv+XZb8tgT76TCJ1waKr2NiGL9iGjkKU5DRSfugQnAYCswIlPWmX/RWHbNO
	 S/8VScRQ6cyBw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id EC97B405A4;
	Wed,  9 Dec 2026 16:01:31 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id B78CC9E2
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:01:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9D1D74013F
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:01:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lhmT1lmKQ0u3 for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 16:01:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 326A140048
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::1;
 helo=db3pr0202cu003.outbound.protection.outlook.com;
 envelope-from=quentin.schulz@cherry.de; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=cherry.de
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256
 header.s=selector1 header.b=lnwP+d0O
Received: from DB3PR0202CU003.outbound.protection.outlook.com
 (mail-northeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::1])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 326A140048
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:01:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cherry.de; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FYTO/UA0leE/TubXtlLPPa5PI5/uV0J2Bw2tCkYlrU0=;
 b=lnwP+d0OQ5k4p0vyuqBYKEYIGdftjTi9BJ1JaLS0gw9dJurU4nRv9nlCsb7ftlarmKEvob57kSu7xSbwluS3wdNjzAiSwRPPt/VKeMP9IvyVo6kVVKV7YlFOSbTZVwF+viap40C46042R97dVwvnwD0yx34gAauA0D8ySZvJvr0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=cherry.de;
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com (2603:10a6:102:4ab::7)
 by BESPR04MB491983.eurprd04.prod.outlook.com with HTTP via P2P;
 Wed, 9 Dec 2026 16:01:21 +0000
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d]) by PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d%5]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 16:01:21 +0000
Message-ID: <ce025bd8-ab2a-4b9d-b4fb-377ba333cf81@cherry.de>
Date: Wed, 9 Dec 2026 17:01:19 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 08/10] binman: test: check image signatures for signed FIT
 images
To: David Lechner <dlechner@baylibre.com>,
 Quentin Schulz <foss+uboot@0leil.net>, u-boot@lists.u-boot-project.org,
 Stefan Herbrechtsmeier <stefan.herbrechtsmeier@weidmueller.com>
Cc: Alper Nebi Yasak <alpernebiyasak@gmail.com>, Tom Rini <trini@konsulko.com>,
 =?UTF-8?Q?J=C3=A9r=C3=A9mie_Dautheribes_=28Schneider_Electric=29?=
 <jeremie.dautheribes@bootlin.com>, =?UTF-8?Q?Konrad_Vit=C3=A9?=
 <konrad.vite@cherry.de>, Aristo Chen <aristo.chen@canonical.com>
References: <20261203-binman-test-misc-v1-0-eb7dcb980c12@cherry.de>
 <20261203-binman-test-misc-v1-8-eb7dcb980c12@cherry.de>
 <49c8d47a-244e-4f8c-a85f-7457b6567dec@baylibre.com>
Content-Language: en-US
From: Quentin Schulz <quentin.schulz@cherry.de>
In-Reply-To: <49c8d47a-244e-4f8c-a85f-7457b6567dec@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: VE1PR03CA0046.eurprd03.prod.outlook.com
 (2603:10a6:802:a0::29) To PA3PR04MB11153.eurprd04.prod.outlook.com
 (2603:10a6:102:4ab::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PA3PR04MB11153:EE_|BESPR04MB491983:EE_
X-MS-PublicTrafficType: Email
client-request-id: 3be2bbda-e2f8-45b6-bbc1-22f1176d0941
request-id: 0285f5e7-bdbb-4b63-36fb-08df560daace
X-MS-Office365-Filtering-Correlation-Id: 0285f5e7-bdbb-4b63-36fb-08df560daace
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|10070799003|1800799024|366016|23010399003|11063799006|4143699003|6133799003|261009223027099003|3023799007|22082099003|18002099003|56012099006|10067099003|261026140227099003|261102123227099003|261022075727099003|261022115727099003|261028144727099003|261026121527099003|261021123027099003|261021121427099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: aq4NUM+/FqxgKxM+QQSgfZjTeIDh9ImJ4r4STFeJHir9JgEcEcuOFnfBYRByD1LEKJucZQNCm1OMg3CzlTsWvMDe5ibwSrrB3Mm+gIzyavzYDKEcwztGfK5bjhriOxgB3jlF2MQ6AkiUx5rjoGvBszT2cWxva8oWuIyeIUAbNBtLFXNwnJKzi2z0YVtDzqVjMD2IpAMmdcSCZT/43dhtGYR15+uHTP3ieI5vsWsdUtLUTLgArkgF2SiwaNGDMzJvpEzZWFnbQjITNgTOelE/oNPoG8m5VcS9JEX9ke5IYE4i2mRp60MiH1cI7C8Ap4/xrMW+kYBFQRJ+nOg9ERfwSb/K90/eZFH06N1DwY+GpYSh9bA6lY8nUm96XUS0qZscEm1Pr0IFP3TGYMMofvQlWRsaK6X5uihjTzTd8IvzyscU3jxc0v6GgQENCWUTfodPdCdByLdKZH6aQ4M056y8rYCWx6naVJH5YiOAdNL9A7WCAxq+EZ2uM+8ebwrsIIOn5l9TH/tPRrNLr+AKZhs+uJqE+NEyyuYQl2jP+ktgxnDCHFg/RRhLoas7igFOJT2RK4953WT3uvphiscdv+cuRJns4AljoFIkG5KrwLVvXhk7RJUEVx4uti8SOIxo0Gp77B5DgEY4c3FeOYWgS1zICOFQXXtBEtLqvhPHX1in0oM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(10070799003)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(6133799003)(261009223027099003)(3023799007)(22082099003)(18002099003)(56012099006)(10067099003)(261026140227099003)(261102123227099003)(261022075727099003)(261022115727099003)(261028144727099003)(261026121527099003)(261021123027099003)(261021121427099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ejBOZ2VZN25uNkFOQW51WXhmdGJmUW5La0JGb0JmTHpZR3R3djluc28xcGJU?=
 =?utf-8?B?R2x5L1RhYmVzSjhKempwSHE5NFI4L3lWR29aa1dySWxhWDVJVGYzZU9KRXR6?=
 =?utf-8?B?NEY1MFJUQkNPcFZpcS9MNG1TSW12Ym5pK3RaSXRRNXMvZ3NvK0NUR0Z2ek9J?=
 =?utf-8?B?OHJFbnl6UmEyWDhacnhYcGJmMWZQNDJsdVczUldkVUNLNmNCV2s5eG9UQ3hN?=
 =?utf-8?B?dm9UT3BUVHJ6MldwMkZDekt2QzZwMEVVZXppM2cvanRpVUJXZGVnQWxZSXhv?=
 =?utf-8?B?b3JTSFhSVisrMnIzVFRRVEdYeWxnbTBraFRWZytxRmMza0VpRTJ5eTVMWVdV?=
 =?utf-8?B?WTBRVzJ2WEdMeWVkR2lvYWVQK0lkSXhOMWREeHU1a1lhVlI3OXpZb1FnZnZ4?=
 =?utf-8?B?VC9uS2U0bHdWYUVocEJBVFoyb2hDaS9VWFRndFk2NHZ6eitCem5wVVlTVTYy?=
 =?utf-8?B?akUwNjJCVW5SS2VZUkc3QkJFdThMZDN4Q0hhT2IwL3k4MUhSTlBVVGFEK25R?=
 =?utf-8?B?OG11MWFkaGxab0xxTGltcDk2b3dmZlFZMGkyckJ5TmQ0K2ora0hyaXBBZ3Zx?=
 =?utf-8?B?OUVaczd5TzlpZWI1Ykd4OVh4OUtxNFFGeis2QTBSRGFWclBnOGRBMjFzVlZY?=
 =?utf-8?B?TzZ2OVFydmxRK1IyZkhhTTY4aDIzOHJPNklHdkd0cXU5TFpVelF2VGpxWlMz?=
 =?utf-8?B?N2dlY0dsenhXSGNYaSsrM1lVYVZSQTAvSXBxSGRqV3pSbExJV2pZaVY4TzlG?=
 =?utf-8?B?cVNXUWJxQi9HQUt2ZC95R2lnTnBGZTlkTU1LMWJwSEk3d09xdE0yK3I0NFRi?=
 =?utf-8?B?Tk5yK2FvbDdhcWlCUTdwYk8rNERpb2JTbUswMldBZitPdTRDWFZKTEo5RUtL?=
 =?utf-8?B?UUhacTJxUHJFOFRlbmYvL0dnU0lDT1dUSERPdGRDUGV1VEtDZFYxaEE0MW5k?=
 =?utf-8?B?cG5lN2xORUYrNHpBRDRNbkNCUGxBN0ZXZ2pPdXRUTkhLcmF3R2hIOTljS01K?=
 =?utf-8?B?NFB1K1F3a253WWxXQS9sYWJBdFErQWtwWTlOcFJ6T2MwZnJSZGpCUldMYW9H?=
 =?utf-8?B?Y1VkcXNCeHhyNnAxVEsyMVhnRW9OUXdDSHNLc3dtcXBwTWV6RmF5Y0hnclN2?=
 =?utf-8?B?cjN5aDUxQ1lYaEpCT05wRUNQdWhUVWhSNTArV2lBd25MalZYTFI4WlVIMWhX?=
 =?utf-8?B?UG90bFJPN0xPSzFlSWptVU9VQXJsLzdOQkNBVE9vY3gyYTc2OE41NS9nQUky?=
 =?utf-8?B?bDhyOG5taTFPNnRiVTN2S0NvT3ZzL1ZrRTB5YWVCaVRiWjQyazNLSHhNMmF2?=
 =?utf-8?B?SmE2WXF1Z3pJTmkvL3h4OVJnV2lmNFJRYk1PUVlMb3dmYUJMb2UxT2pEdEcr?=
 =?utf-8?B?QUoyWnlqRGtIRXFSZDlyZUI2Z1pUMFFsa1NJcGsySDE1aTJ3S3RlT0pvdUY3?=
 =?utf-8?B?SUMzWDJuOFBMOVlOUXRURmJDbS9oejdFYkhSVk44Q2dORnBEc2tjelYyRjU2?=
 =?utf-8?B?am9yYlR3cnlFZWtCWkRnTC9xbkFaSWJoa2s2M0RtaDltOEZTRk9mUWFVS3FG?=
 =?utf-8?B?S0tpR3hiN3F5bm00bGdkVTFqMzI2MHU2RVJBUGZGZSswaTJnczJ1LzV0NC9z?=
 =?utf-8?B?TGUzT0JxRFliWjc1ZFZFcVBSbzgzTVNHY1RSYU85d3UvSzFLT1I4TDZuQWRW?=
 =?utf-8?B?Y2w0dVBTcm1EbUxQUXpBaHl3b3dBOWY4dWZtZ0x2Wm1iVlptZ3dnVkNCQmJB?=
 =?utf-8?B?eE9sekJQSTVOZjZHVG9PWlNwWDZPWXVNYmtkK2kwTjQ2UGwrYWVzc0RUNVd1?=
 =?utf-8?B?U1VrNEM0OUxOdDVtZVQ3ZnR4dVpSbFpROTJ3MXY2cWJxc2ZCbjdKRzdPU3BB?=
 =?utf-8?B?UWUyTlVBQ1JsTXZpUWQ4ZVBhS0I4SjlHMHdVL2xkbVZFWmR4d3FKUS9GaFoz?=
 =?utf-8?B?clFKRTNjOUU4RVRrMmExV2MwM2ZJMFJ0RWtCZ3poUUFOSXdyb3BqU0MrVnR6?=
 =?utf-8?B?cHZudXVURWMyUTFidVdvenJ6eWtQZUFQUEhHTDVMaE85MUdYYkVXdC9KaDkv?=
 =?utf-8?B?WlVjQmFqM3ppVmN1cER0ZS9NYUsrUHRkYUQ1VHI0MEtjNkJ1VWplUFZKeTFW?=
 =?utf-8?B?ankwMTBBM0wrTHNKQ3F4WVJyaHZPd3NERUVnMHVZenNEZXpZSENOVjRuQUQv?=
 =?utf-8?B?cFBHbDExY1lrSzZPQUsvZVMwYWY0UHljTjJUWVBCTjl5b0NTZWVheE9hanNU?=
 =?utf-8?B?SlZzeHhzYVU0OHBMVWxxS0Z2RzZZZlB1QTFRcndJcmlkMncrWU9XWktUbmFG?=
 =?utf-8?B?UTJhTWhLVnQ0b2tySmV4WTNkWGNYWnNJZ1R5R01HRFVybWdZcHZaVE12YVdq?=
 =?utf-8?Q?YhmlNYq7uDUK8qG0qov0fwtmMJXYB5wFfq4Rbo+xfLYTh?=
X-MS-Exchange-AntiSpam-MessageData-1: +kmC0GIi/uuJ9QVG7NkMkB+GYVN42k3o7Qo=
X-OriginatorOrg: cherry.de
X-MS-Exchange-CrossTenant-Network-Message-Id: 0285f5e7-bdbb-4b63-36fb-08df560daace
X-MS-Exchange-CrossTenant-AuthSource: PA3PR04MB11153.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:01:21.2142 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5e0e1b52-21b5-4e7b-83bb-514ec460677e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WiaIjO9Yf0sEfz9G90+m0FfELUb2KqmYtjLDxPD2uBd8LsEiWwN7wrhIzoLoDpWeXIGt2leA2G38OiVm/BFpDYBSGiB5Wff9Mto3g1LP5sw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BESPR04MB491983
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

Hi David,

On 12/8/26 10:34 PM, David Lechner wrote:
> On 12/3/26 8:03 AM, Quentin Schulz wrote:
>> From: Quentin Schulz <quentin.schulz@cherry.de>
>>
>> The FIT images generated in these tests actually have both
>> per-configuration-node and per-image-node signatures, so we can test all
>> are properly signed in the same test by simply adding an additional
>> check with only the "required" property of the control DTB changed to
>> "image" and run self._CheckSign again with the new control DTB.
>>
>> Signed-off-by: Quentin Schulz <quentin.schulz@cherry.de>
>> ---
>>   tools/binman/ftest.py | 73 ++++++++++++++++++++++++++++++++++++++++++++-------
>>   1 file changed, 64 insertions(+), 9 deletions(-)
>>
>> diff --git a/tools/binman/ftest.py b/tools/binman/ftest.py
>> index 985059eaad13..194665090d6d 100644
>> --- a/tools/binman/ftest.py
>> +++ b/tools/binman/ftest.py
>> @@ -8491,15 +8491,20 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
>>               self.assertIsNotNone(signature.props.get('value'))
>>   
>>           fit = tools.get_output_filename('fit.fit')
>> -        some_dtb = tools.get_output_filename('source.dtb')
>> -        dtb_data = fdt.Fdt(some_dtb)
>> +        orig_dtb = tools.get_output_filename('source.dtb')
>> +        dtb_data = fdt.Fdt(orig_dtb)
>>           dtb_data.Scan()
>>           signature_node = dtb_data.GetNode('/signature')
>>           self.assertIsNone(signature_node,
>>                             "source.dtb mustn't already have a signature node")
>> -        tools.run('fdt_add_pubkey', '-a', 'sha256,rsa2048', '-k', self._indir,
>> -                  '-n', 'rsa2048', '-r', 'conf', some_dtb)
>> -        self._CheckSign(fit, some_dtb, 'rsa2048', 'conf')
>> +        for required in ('conf', 'image'):
>> +            # Copy a DTB without a signature node to make sure we aren't
>> +            # relying on leftovers.
>> +            some_dtb = tools.get_output_filename(f'source-{required}.dtb')
>> +            shutil.copy(orig_dtb, some_dtb)
>> +            tools.run('fdt_add_pubkey', '-a', 'sha256,rsa2048', '-k',
>> +                      self._indir, '-n', 'rsa2048', '-r', required, some_dtb)
>> +            self._CheckSign(fit, some_dtb, 'rsa2048', required)
>>   
>>       def testFitSignKeydir(self):
>>           """Test that the keydir EntryArg is passed to mkimage"""
>> @@ -8590,10 +8595,20 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
>>               self.assertIsNotNone(signature.props.get('value'))
>>   
>>           fit = tools.get_output_filename('fit.fit')
>> -        some_dtb = tools.get_output_filename('source.dtb')
>> -        tools.run('fdt_add_pubkey', '-a', 'sha256,rsa4096', '-k', self._indir,
>> -                  '-n', 'dev', '-r', 'conf', some_dtb)
>> -        self._CheckSign(fit, some_dtb, 'dev', 'conf')
>> +        orig_dtb = tools.get_output_filename('source.dtb')
>> +        dtb_data = fdt.Fdt(orig_dtb)
>> +        dtb_data.Scan()
>> +        signature_node = dtb_data.GetNode('/signature')
>> +        self.assertIsNone(signature_node,
>> +                          "source.dtb mustn't already have a signature node")
>> +        for required in ('conf', 'image'):
>> +            # Copy a DTB without a signature node to make sure we aren't
>> +            # relying on leftovers.
>> +            some_dtb = tools.get_output_filename(f'source-{required}.dtb')
>> +            shutil.copy(orig_dtb, some_dtb)
>> +            tools.run('fdt_add_pubkey', '-a', 'sha256,rsa4096', '-k',
>> +                      self._indir, '-n', 'dev', '-r', required, some_dtb)
>> +            self._CheckSign(fit, some_dtb, 'dev', required)
>>   
>>       def testFitSignEngineNotSupp(self):
>>           """Test that attempting to sign an image with FIT with an OpenSSL Engine
>> @@ -8748,6 +8763,26 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
>>           fit = tools.get_output_filename('fit.fit')
>>           self._CheckSign(fit, pubkey_dtb, 'test_key', 'conf')
>>   
>> +        # While it's the same basename as pubkey_dtb, this one points to
>> +        # source.dtb file generated by self._DoReadFileDtb() from this function
>> +        # and not from self._PrepareSignEnv(). This one doesn't have (yet) a
>> +        # signature node.
>> +        orig_dtb = tools.get_output_filename('source.dtb')
>> +        dtb_data = fdt.Fdt(orig_dtb)
>> +        dtb_data.Scan()
>> +        signature_node = dtb_data.GetNode('/signature')
>> +        self.assertIsNone(signature_node,
>> +                          "source.dtb mustn't already have a signature node")
>> +        # Copy a DTB without a signature node to make sure we aren't
>> +        # relying on leftovers.
>> +        some_dtb = tools.get_output_filename('source-image.dtb')
>> +        shutil.copy(orig_dtb, some_dtb)
>> +        # The generated key is stored next to pubkey_dtb
>> +        keydir = os.path.dirname(pubkey_dtb)
>> +        tools.run('fdt_add_pubkey', '-a', 'sha256,rsa4096', '-k', keydir,
>> +                  '-n', 'test_key', '-r', 'image', some_dtb)
>> +        self._CheckSign(fit, some_dtb, 'test_key', 'image')
>> +
>>       def testFitSignPKCS11Object(self):
>>           """Test that image with FIT and signature nodes can be signed with a
>>              PKCS11 OpenSSL Engine with a specified object="""
>> @@ -8837,6 +8872,26 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
>>           fit = tools.get_output_filename('fit.fit')
>>           self._CheckSign(fit, pubkey_dtb, 'test_key', 'conf')
>>   
>> +        # While it's the same basename as pubkey_dtb, this one points to
>> +        # source.dtb file generated by self._DoReadFileDtb() from this function
>> +        # and not from self._PrepareSignEnv(). This one doesn't have (yet) a
>> +        # signature node.
>> +        orig_dtb = tools.get_output_filename('source.dtb')
>> +        dtb_data = fdt.Fdt(orig_dtb)
>> +        dtb_data.Scan()
>> +        signature_node = dtb_data.GetNode('/signature')
>> +        self.assertIsNone(signature_node,
>> +                          "source.dtb mustn't already have a signature node")
>> +        # Copy a DTB without a signature node to make sure we aren't
>> +        # relying on leftovers.
>> +        some_dtb = tools.get_output_filename('source-image.dtb')
>> +        shutil.copy(orig_dtb, some_dtb)
>> +        # The generated key is stored next to pubkey_dtb
>> +        keydir = os.path.dirname(pubkey_dtb)
>> +        tools.run('fdt_add_pubkey', '-a', 'sha256,rsa4096', '-k', keydir,
>> +                  '-n', 'test_key', '-r', 'image', some_dtb)
>> +        self._CheckSign(fit, some_dtb, 'test_key', 'image')
>> +
>>       def testFitSignKeyNotFound(self):
>>           """Test that missing keys raise an error"""
>>           if not elf.ELF_TOOLS:
>>
> 
> Looks like a decent size of code repeated in each test. Should we make a
> helper function?

I've decided to go with "generating" an empty DTB in the input 
directory, add a new function that generates a new empty DTB file and 
calls fdt_add_pubkey on it, and make all callers of fdt_add_pubkey to 
use that new function. This should make it a bit more palatable. I've 
tried various other factoring out but there's too many assumptions here 
and there on the name or location of files, both from binman itself and 
its test suite. If you have some idea in mind, please suggest, I'll send 
the v2 with that for now.

Cheers,
Quentin
