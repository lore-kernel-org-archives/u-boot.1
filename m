Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AEB8606A329
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 18:58:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=0N5BmLjh;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=eMQFpVYT
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id BF3B460F79;
	Thu, 17 Dec 2026 18:58:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KFObL4gm9OxF; Thu, 17 Dec 2026 18:58:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 568A860F83
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797533892;
	b=JXsXBKDo2pxMGoxm0ZETNrq18nvfg/gq2IVy0aP9dJAInkGzLuZW5+CWYDirIqyLzVOd
	 G7sN8kZvFHqHW1e5qEWlycvG364OgrpW4RsBOEmeVE8b2dueC2G7m/2h00BdMf4AmzsYr
	 C5ShqKrNPMizjBJKCdttFKITQU0OUu1zKHIsqoa5xTG5et+Z6QHFWfazz0svGaBesVJtl
	 siRq2y/TJVNuNL00r/+MklTyDg9N0DDMO7ztXLzcSwqxM7cQ7HYKZufesNkhTVdIptUlL
	 1ifM9WPJTLdfcge/Jq60DY4Veda3NfmAz9EQvKYhMgb3NTtbjSg37aUSkyBbBdKX0lg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797533892;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=6lqbf/uXZrtMmo0bFFJaGtwzY2CbKF3z6hsZXMFp0sc=;
	b=XPfSd+lua73uBaXNhC+mJ+FztFC/t9CcoK+LVrLqIfKtm+8fPpKVtpaE/ARHwMXTtnMD
	 ugFZIam3Ci7OjfPQBtd0hrIlmMVATaJ8boEGBSWZH2WwH3ThJefssOVDvn89U2ysrrPik
	 kGkgG8fv6iImdMfWIpOusCoVJBzkLB9ewIbNKwjymib6ZlTysNxjoVwheu/F3HkGgTg1W
	 dNtFqG8BZTk9LuSF4/aBtHF2HEM4CD59iw+HyU/9wpmm8v5+GJNEzdnz0bOYWE9C29/6s
	 q9avwsXgulG15+yfEW8ezGRFg0p8RHHEHfcgBW5WRqSSPnyPJERKCnuqNksnLD/2pMA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797533892;
	bh=6lqbf/uXZrtMmo0bFFJaGtwzY2CbKF3z6hsZXMFp0sc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=0N5BmLjhHyxx+ixun7P/55T5SoQHpjku3SX3XbEU91bZagEi8537lrW3knDwhSHyS
	 RW+MzuGpzNHY1vbHWaTz414Urds8kCtvfoUlY2R8nJScZIHdzvQb89kYkwgmSrmJnH
	 gOSs7V+5/Gxs9UVSUkx4IGsBgs7fVfQMT8PFNDzaWXAO2VllvBdLV5CaC7qNUA6w5r
	 BAqFFMZ81OWNslj0kMHmF6x01zcVHX/l1AW0ntnLZo778wmTSmQ+atMH815C+mmyQ9
	 16ancX9OcG65Cmx5kAnNeKYvVbZcLv8BxJmPfiAvlkEE94Xxu1I7frlxW4uHvFf8wD
	 wryE2qvOx1tsA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 568A860F83;
	Thu, 17 Dec 2026 18:58:12 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id F298F1BF
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 18:58:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id F06D78223C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 18:58:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Cr4yOjz6yKrZ for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 18:58:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2DB928223B
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:d101::"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:111:f403:d101::;
 helo=bn8pr05cu002.outbound.protection.outlook.com;
 envelope-from=andres.cera@hotmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256
 header.s=selector1 header.b=eMQFpVYT
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azolkn190110000.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:d101::])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2DB928223B
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 18:58:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6lqbf/uXZrtMmo0bFFJaGtwzY2CbKF3z6hsZXMFp0sc=;
 b=eMQFpVYT1i9qMZiZL3ICO3zEaZiazi2igC+m7J0kuhV8TyQ2PenwvUHC+Lxa1N3FSAiXngyU5cUTaYlGt/YX6JKL6/cKFeaNyjY+1XpcOL53Rv1Csu8OEoFDJoUZuGikdSNxCneXIhfl5HHh4PGLvHYZww3ov55OB81opF6PD/VOWW7FCav1ffZfBaK9rrZMto2a8L3RcSyljNniooEbGXymS/kEbCx+MVVXLWJlpfFJS8b1lthvTYFQetKSMALFh3dOrF9XHqA4iWM0WIAq8t1CoXbf2FNw/nbEvszkQG2Vu0ihtwL5xYoIAHCtRpyZ+zcSPTTCPXrywz0bceQBDA==
Received: from BL0PR07MB4132.namprd07.prod.outlook.com (2603:10b6:207:4e::18)
 by SA1PR07MB11896.namprd07.prod.outlook.com (2603:10b6:806:4bf::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 18:58:05 +0000
Received: from BL0PR07MB4132.namprd07.prod.outlook.com
 ([fe80::5e1d:b6c6:8df0:42aa]) by BL0PR07MB4132.namprd07.prod.outlook.com
 ([fe80::5e1d:b6c6:8df0:42aa%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 18:58:05 +0000
From: Andres Cera <Andres.cera@hotmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Sebastian Reichel <sebastian.reichel@collabora.com>,
 Marek Vasut <marek.vasut+usb@mailbox.org>, Tom Rini <trini@konsulko.com>,
 Peng Fan <peng.fan@nxp.com>, Eugen Hristev <ehristev@kernel.org>,
 Jonas Karlman <jonas@kwiboo.se>, Quentin Schulz <u-boot@0leil.net>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
Subject: [PATCH v2 1/5] usb: tcpm: fusb302: Preserve queued data on RX
 re-enable
Date: Thu, 17 Dec 2026 13:57:54 -0500
Message-ID: <BL0PR07MB413206C1068639A39E04A856FB5D2@BL0PR07MB4132.namprd07.prod.outlook.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <BL0PR07MB4132D83AE2D5E20D921034B3FB5D2@BL0PR07MB4132.namprd07.prod.outlook.com>
References: <BL0PR07MB4132D83AE2D5E20D921034B3FB5D2@BL0PR07MB4132.namprd07.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LV3P220CA0076.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:408:2c5::20) To BL0PR07MB4132.namprd07.prod.outlook.com
 (2603:10b6:207:4e::18)
X-Microsoft-Original-Message-ID: <20261217185758.4192041-2-Andres.cera@hotmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL0PR07MB4132:EE_|SA1PR07MB11896:EE_
X-MS-Office365-Filtering-Correlation-Id: 7c6fba62-4941-464e-c8e0-08df5c6fadc4
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|41001999006|24021099003|25010399006|6090799003|25031999004|260925184616899003|4140399003|19110799012|15080799012|23021999003|5072599009|8060799015|12091999003|52005399003|40105399003|56899033|440099028|3412199025;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?byt2ckRONzBYSjI3emY0VThZc3BnTHF6N1lDUjFZQ21mSXhlZGFaUFZZZSti?=
 =?utf-8?B?ZUJ6WWRGMTZlODkyNkUyU3I2MmRoZzViZ1Q0clJ0NlltcGE0eHkrRU5pRFl6?=
 =?utf-8?B?UUlWVk9BNTYzQ1NWS2hzZDJhY3Jwb3RlMnp4WjVpUzBJWEkyOHcrR3pDd2VS?=
 =?utf-8?B?a05DVWVaMVcxZWRxempDQ2xiZUkwVGFZODJmbTFjeC9SdnI4K3RDUUIrMEFV?=
 =?utf-8?B?T2hIUnpOeUZobUNMTm02N0xwTDVHQk5VN3dSTTZkQ0wzL0RLcnU1VzJiZ3lk?=
 =?utf-8?B?Q3Buakp1c3pYVjE0ZXpCaTlsZG02K3VMVWJpdnlrbHR1K0RTY29LZlpmSVJn?=
 =?utf-8?B?UzN5ZEFQRGlOaWFFZ2QrWGxUL3BIRitUc1hFMytmd0lFRHBydWdyRHRvU21E?=
 =?utf-8?B?M2NaZzdtQmpYSDVBaG1vZWthdElNNDIyL2xueGZFakNVM2FLZEdXTUt4Skh1?=
 =?utf-8?B?eTNVNnRpOWwrWWRIc3ROYUQyeCtaV25TMm0rRTNNSUowWnVoNTd6UklIMzA2?=
 =?utf-8?B?am5zRG5WRE1lSHhGdHNKdUtKazdtSk8vSk80L2NLd1VwalZEL3ZwZm9Zbnp6?=
 =?utf-8?B?MzhpcHRqcHBUSnpXUmgzeWczOFlnQzZFMjFxdTFuZmdTa2Q5NjJXUDZFZ3lu?=
 =?utf-8?B?NDd0NlE4ckJCYW1NbGNDcDMwaDY5UWhLOG1wandCWUxvbVBkUkdLenJoZi9X?=
 =?utf-8?B?VnhkbmJZSVVUY0J0NHY0cUdxNU91MWtaaVZuMkR5amZYTGxIRzZ1T1JXcTBr?=
 =?utf-8?B?UGdlRThpOFVIc015bldKNXZhRk5lOThhUzhoWGZZemU0WUxGcDZObDVZOVBk?=
 =?utf-8?B?aG5qTGFMemJyVG9lSzNZalpMY0N4NGlCZUlUSnNoVmpTMitndVEwVS9HUVpn?=
 =?utf-8?B?c3NZQUFnVkFzL0tOejZNckhrQTQ4bDZKeWNxanJxNEJnN01QdzFkTGthaGU3?=
 =?utf-8?B?NW9MZksxNGhsbERoaW9jRVB3N2t3Mkg2eUlxM0FFNzB5bys3OTk3N0NVRndz?=
 =?utf-8?B?NEtPbVlIVjI5LzhUNFdqeXFPZUpVQW9xOVo0ZUk5NFVGdktuaUNkeWFJaVdm?=
 =?utf-8?B?QUpSeFJVWnEyeFJWelJMVHdQTUNsTEJ1ay9vbjRZbUtzUkErNU8xTkl0WTlC?=
 =?utf-8?B?eGlLK2NhN2xjY2RHdzNYWjV2OEFiRS9iUVowMUNVSnRTMUdCejJkOG4zOVpR?=
 =?utf-8?B?YndtNUdqSk9lbmxDV1dGQlJiMlFrNWhvYmZHUWUrL0tKMEQ3dldFdDhxREp1?=
 =?utf-8?B?QWJTVlNMdUZoZ3N3MG42ZzZnMjJmWjZUMCtYQklPb09zRlBFNmlQMVVsU2RE?=
 =?utf-8?B?cmpTVjBvSXVlZ1hIdVphd2RUVlUxbGhWWUdqQXBZdjZXUjRYV1QxUEhsRFVv?=
 =?utf-8?B?cXhrdVNxU2M1eTMwSUxWcWZFbkhtZm9ydWtoK0ZGRjJzQzA4eHlIdU5JVmRR?=
 =?utf-8?Q?Tf9jPJm8?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Q0xPaGIzUTBlVHJjUlhhbEhsb3F5NnJKd3RRMlpXbnVQamE0VmhjRytlcW1v?=
 =?utf-8?B?RGxYc2o4VnYvRVo1QzRldjlxSUUxTzBDSHdDZmlFT2IxNUFKWGxFczd0elFP?=
 =?utf-8?B?SjBDNGh2VmovMHpONTlzMWxuV1g3NGxNT2tyT25hRVRBcU5HcmRjMVZ6Rnho?=
 =?utf-8?B?Y0pCOWIxR2lCblIycU1TYzdDSEhXN1VKWXVXdjlpQlhRb2JXbTlLQ2RnaVo5?=
 =?utf-8?B?OTM4enpLSkdpSmJacDRvMWV2Wno5ZWU1ckZhSFAydnZySFNqclg2a2F1QWpX?=
 =?utf-8?B?aXZuckVkTk9LdmFkY1hYSnNEZ04wbzFZWk9id2krR1lnb0ZiUitsSVRQem1k?=
 =?utf-8?B?bmUyM2o1aUNHdFI2MnAybGpVRnNYUTVrMmRCYTZaanZYQ3NwdEx5NnJSN2F1?=
 =?utf-8?B?SGNSM0pHclBnQ0Y5a2Zab2R4OHFPQWZ6NkpldnArNVM0M2hYZ0JGdzY1cHJ1?=
 =?utf-8?B?RXdsZzFvc0JhNDBkWjZZck5XMGY0TTdSdURHSWU4cEJaOExFWXhjalM2TDlo?=
 =?utf-8?B?cHNPWkp5Qm8yc1E0NjNvVy8xQUhmZzdXb05ENHZ5OVJ5QmFET3djRUtBWkh4?=
 =?utf-8?B?aDgwdW1TUHhPQ0tKcVN0dnRTVjZZcUtTdzhGTFVpN05haDB2djdnbTI4U1pw?=
 =?utf-8?B?K2hvYmRKYXhhOW42REhFYVQxQkc3UVI0SHFwbElrdW5XQzE3TGloNyswcy9C?=
 =?utf-8?B?OWN3T2VEUVJRNTY5aFdNSGlVVi95QURTazJ3QnZpN0JqVWVmYUV0VlhXeVlQ?=
 =?utf-8?B?TjB0RUhGVTFyZUh1c2tjcm9yblVnRkNjZjJlNnA3R2wyTUNJRjV1TGRuQXhK?=
 =?utf-8?B?cjY2aTFwUVh2cmI2SlpnblFkbmt0Zjc5R3hyYzlhVGZmS0dwS2VxK0Y4YUFa?=
 =?utf-8?B?ZC8yTjdzVXBPaDErMFFJUEl2ZWs2ZE5VT2dVazFJUGdLOFljbHNtS2xnME95?=
 =?utf-8?B?T0RWWERrdnhSOEFLTUkyOGpRamtBMzNlRk4xZ1hldWZ1UThtcjJFbXNINlNv?=
 =?utf-8?B?LzcxenZ6SG9Pa2VObE5vaWhRbDUyQUw5QnUyNFo0QjV2S09DVk5SSXJXR3JT?=
 =?utf-8?B?bGF4aXE0N09YVkFrU2RlUytPMXRVT3RqSGhnWjB6d0YyQnNQMzhibUNsam54?=
 =?utf-8?B?Z3BnaDdwbXpxWVJTYlE1a3JzZm5zWlpuTzNhcFV4SnBJSS94VWo2RG5lSmFF?=
 =?utf-8?B?Zm85NkxlWW81WGtNYjZBVjlXZ2VBaWRtVGpDbDUvOXNoeHViaUJlMmx3dUlQ?=
 =?utf-8?B?czJROEpzZEtzeTZPYTkvK2krckJkVFJmdEZVTTRBNDN6TUVydW90cEhxSXNy?=
 =?utf-8?B?Y0p0dFVLOU9MOTRlajYzOXVaRCtvZ3RMN3liemt2dXNSUDR0UjczaFZlZDc4?=
 =?utf-8?B?YVVUVUtSS3pKZW5ZTytqNG1rS0JaSU9hWkpnNTUzZHFqZjR0ZjE2YXZuTW5V?=
 =?utf-8?B?amdSK01ISkFUVldxMG9PSWFibTJUN2d4ZTZmWnk4OVdUK1RoOXFrTmo4ZUho?=
 =?utf-8?B?U1hydE9KOVNqTm43WjVPT1hPWlFKN1NoeUJyK2lKNnVicWtGcUt1aStGcmha?=
 =?utf-8?B?cXZyVEltTDFLcHFxNUpkbVBVdW9SenBFbzU2bFJLWCtXZFg0bDg4QWx3RFli?=
 =?utf-8?B?Tk9jeVVyYWhlVVlKSGJpZit1dzh4NDFRaDlwS2xibGZxUkRHZFVTNEdSVVJi?=
 =?utf-8?B?VWVzcW9zR085eFlZRE55NGw2NXRRVHdubDFnakhCOFRPNEFvTEdGMllsVDY5?=
 =?utf-8?B?clFCNVZSWWNtRklxRTYyaTVYUzRCbXQ2QlJiMjBVMVhrVXlRU3NxTklEZEF6?=
 =?utf-8?B?dEhRRGlWWVVUU1BpM05XSWU4LzNta25YcmVxSFRjRWJqWnNZRG5RcHZ3N0hZ?=
 =?utf-8?Q?4JdJDt78QAP//?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-13ed7.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 7c6fba62-4941-464e-c8e0-08df5c6fadc4
X-MS-Exchange-CrossTenant-AuthSource: BL0PR07MB4132.namprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 18:58:04.0407 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR07MB11896
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

TCPM enables reception on entry to SNK_WAIT_CAPABILITIES. When a
Soft Reset is accepted, the next Source_Capabilities may already
be in the FIFO and acknowledged by the controller. Flushing both
FIFOs at this point drops that offer before TCPM can request power.

Remember a successful enable and leave the FIFOs alone on repeated
enables. Keep the flush on disable and on the next fresh enable,
including after an unsuccessful configuration attempt.

Signed-off-by: Andres Cera <Andres.cera@hotmail.com>
---
Changes in v2: None.

 drivers/usb/tcpm/fusb302.c |    8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/usb/tcpm/fusb302.c b/drivers/usb/tcpm/fusb302.c
index fe93ff3d..c0f143f8 100644
--- a/drivers/usb/tcpm/fusb302.c
+++ b/drivers/usb/tcpm/fusb302.c
@@ -51,6 +51,7 @@ struct fusb302_chip {
 	/* port status */
 	bool vconn_on;
 	bool vbus_present;
+	bool pd_rx_enabled;
 	enum typec_cc_polarity cc_polarity;
 	enum typec_cc_status cc1;
 	enum typec_cc_status cc2;
@@ -558,8 +559,14 @@ static int fusb302_pd_set_interrupts(struct udevice *dev, bool on)
 
 static int fusb302_set_pd_rx(struct udevice *dev, bool on)
 {
+	struct fusb302_chip *chip = dev_get_priv(dev);
 	int ret;
 
+	/* TCPM can re-enter SNK_WAIT_CAPABILITIES with an offer queued. */
+	if (on && chip->pd_rx_enabled)
+		return 0;
+
+	chip->pd_rx_enabled = false;
 	ret = fusb302_pd_rx_flush(dev);
 	if (ret) {
 		dev_err(dev, "cannot flush pd rx buffer: %d\n", ret);
@@ -582,6 +589,7 @@ static int fusb302_set_pd_rx(struct udevice *dev, bool on)
 			on ? "on" : "off", ret);
 		goto done;
 	}
+	chip->pd_rx_enabled = on;
 	dev_dbg(dev, "set pd RX %s\n", on ? "on" : "off");
 done:
 	return ret;

-- 
2.56.1

