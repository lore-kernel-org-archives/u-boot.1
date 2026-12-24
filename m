Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1E8A606A31A
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 12:32:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=nekAPiX9;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=AzdZT4fM;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=AzdZT4fM
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id CC9A060B65;
	Thu, 24 Dec 2026 12:32:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rbxNu1hzvwcV; Thu, 24 Dec 2026 12:32:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org BDD3D60C10
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798115536;
	b=qLyIJSrz7pc+rluv+iQmZhjoXcPSDJDiRCTXGgnrNZfEvIkp4IrA3v4Vllf9cH2Wjrth
	 6TfOos8iP91pQFqK2Q28CkLLAzcobSH7JX/IRwthtW3ag+z7ByprYKtDEUOJMGyyEUtBM
	 ONanItUxfix8v2rmzJSidodoCxOuLNtbAHG9PHgL6buWhzs4bk7zGP1h46gBIG0MxuGE+
	 zVzr7GExPRPQ83kz4y+s/hvKd+OFA1dKPbF5UrhjwFKWr8ekMO5NMiVq4mKjaaWuiaqj2
	 VOXyUxrvGbErvvGnaErCaVpIhF3uhiAyLBeChWAkpUUbXbEVPsjigurOLMvs6gB5kEw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798115536;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:DKIM-Signature:Authentication-Results-Original:
	 Received:Received:Message-ID:Date:User-Agent:From:Subject:To:Cc:
	 References:Content-Language:In-Reply-To:Content-Type:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Xdzz2ocNmeZkdFCyWY78GRmxuAg6KHtiaClVz6lKpR4=;
	b=DU0HtQvHMPuGT3rRQREEu/pTIcqCxO21pPWesuRpATYMwd9w+gigRqmZ3ulYXVaFQ5Ts
	 dVRFU3nilw/pWSlL9lBMRcog59tdXGpI+v28tnjS843eM7QYVStL2F987M6803zfMpGO4
	 ir9juHFHD6QjrcPw9ZFMM+KHjiUrv/+XkSAnp4k+uSLyYmpfXIJ7cPRgQvGWO1jttVXOe
	 Raz+APqwWv/Ce5muuoXgHWnmWzOUDEhMw/g1bFQF/Id5k8VjLA91uZ5nnobVx0kCtebYU
	 rbiBSvcKIykg7My01ISy6YZibQhxKlXAS3DqJJpCBNWzisUsylYjigT2gk2k7yoRL0Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=AzdZT4fM;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=AzdZT4fM;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798115536;
	bh=Xdzz2ocNmeZkdFCyWY78GRmxuAg6KHtiaClVz6lKpR4=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=nekAPiX91H3/PO9UBF2mF+o9GBM05msiTTkHlA6No2VwELHF3S/1gseNWvimXAKDW
	 CAzUNhm6+Lno4riL079GK3kcp+tzeI80Wb19OECcdjlLvmzSi1Ukpt/V2WxtKH9I2Y
	 WF6cX2NFjbyk5wQBK2sYc7gYt6RviHkogt/KITcX4creD5SH94cvv5QgcGhHDPJIxM
	 gHTnSkXXC10VUqwiqZoedF9z3GF7t6AUpEnAPyLOTZ4NYvJsjb23gabJmbPSKibclG
	 B4+GGcG7WnjPnOXQG+dpYve8RHGuWe/W25KwgiJADi6pyJjZgUB4tAFO+1PAp8BeZq
	 0MRdOADCWtzsw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BDD3D60C10;
	Thu, 24 Dec 2026 12:32:16 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id E85853A4
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:32:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id DA02060B65
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:32:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4NPV9XiL2o_T for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 12:32:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 9B8A560689
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=2
 smtp.remote-ip="2a01:111:f403:c207::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c207::3;
 helo=mrwpr03cu001.outbound.protection.outlook.com;
 envelope-from=jerome.forissier@arm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=AzdZT4fM; 
 dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=AzdZT4fM
Received: from MRWPR03CU001.outbound.protection.outlook.com
 (mail-francesouthazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c207::3])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9B8A560689
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:32:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Xdzz2ocNmeZkdFCyWY78GRmxuAg6KHtiaClVz6lKpR4=;
 b=AzdZT4fMc5wucCdL4mXI3klH6TjfDWAEE6fCWNzJNQYbW2SGOOZfeEZSOKNsBevTEqoK2F6cUJSFg9Dls8r3mQ1zqIoVluRas9xKJ/BgaEB86OMhIRvW0DAQMWJUvsDlMY6NU/o7FZEtUiGC2i7O4qcVygA53KHPDmgrEsROApE=
Received: from AS4P190CA0058.EURP190.PROD.OUTLOOK.COM (2603:10a6:20b:656::7)
 by PAWPR08MB9782.eurprd08.prod.outlook.com (2603:10a6:102:2e2::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 12:32:06 +0000
Received: from CPH1EPF00000527.eurprd05.prod.outlook.com
 (2603:10a6:20b:656:cafe::52) by AS4P190CA0058.outlook.office365.com
 (2603:10a6:20b:656::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12 via Frontend Transport; Thu,
 24 Dec 2026 12:32:06 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 CPH1EPF00000527.mail.protection.outlook.com (10.167.241.138) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12
 via Frontend Transport; Thu, 24 Dec 2026 12:32:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Xdzz2ocNmeZkdFCyWY78GRmxuAg6KHtiaClVz6lKpR4=;
 b=AzdZT4fMc5wucCdL4mXI3klH6TjfDWAEE6fCWNzJNQYbW2SGOOZfeEZSOKNsBevTEqoK2F6cUJSFg9Dls8r3mQ1zqIoVluRas9xKJ/BgaEB86OMhIRvW0DAQMWJUvsDlMY6NU/o7FZEtUiGC2i7O4qcVygA53KHPDmgrEsROApE=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16) by AS1PR08MB7585.eurprd08.prod.outlook.com with HTTP
 via P2P; Thu, 24 Dec 2026 12:31:32 +0000
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3]) by AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3%3]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 12:31:32 +0000
Message-ID: <f0ca10a6-1fe6-418a-bf09-34ba76678140@arm.com>
Date: Thu, 24 Dec 2026 13:31:31 +0100
User-Agent: Mozilla Thunderbird
From: Jerome Forissier <jerome.forissier@arm.com>
Subject: Re: [PATCH 0/6] cmd: lwip: wget: decompress gzip and zstd while
 downloading
To: iav@iav.lv
Cc: Tom Rini <trini@konsulko.com>, Simon Glass <sjg@chromium.org>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Adriano Cordova <adrianox@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>, u-boot@lists.u-boot-project.org,
 nd@arm.com
References: <20261211-b4-wget-unpack-v1-0-f1224fdfb171@iav.lv>
Content-Language: en-US
In-Reply-To: <20261211-b4-wget-unpack-v1-0-f1224fdfb171@iav.lv>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PA7P264CA0083.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:349::19) To AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR08MB11733:EE_|AS1PR08MB7585:EE_|CPH1EPF00000527:EE_|PAWPR08MB9782:EE_
client-request-id: d0b1fcb8-d623-4499-abee-b7866e925bae
request-id: 8da61db2-dd18-4507-4a17-08df61b9d7ae
X-MS-Office365-Filtering-Correlation-Id: de83578d-5911-4170-22a8-08df61b9eb3c
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|376014|366016|261223233116899003|23010399003|1800799024|261102123227099003|261026121527099003|261021121427099003|261022075727099003|261022115727099003|261021123027099003|261009221227099003|3023799007|10067099003|261009220027099003|261009221727099003|261009223027099003|261009223327099003|11063799006|56012099006|13003099007|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info-Original: tXlcdO1oUiTVAb06SslyodBRKv/FdHaLiO9WrX6wnw+7g1bk+2pcpID0o8w/mL2sNpsMyPnDIaa/vdksBiCFG/ukjOkV6cG0Dq/ynjo3bXdvcUudaxSis+orvIkqVgNmSYMfq64WKx1KZorG2zDwFoIVLj7/xolup1A6Nem2QDwfwk0nuP5aktpMi1P9WJXEs8c+In4x0NV40Dg7mVe/lCXVBW9oOzfC+Db4a7/7LgtbJoFiHBUVzIHJ8iuc/iK5XV1mOM2a25H1MEo1Ah6AJgiB7pQ5UksubwX/eLR5HsJFRevGYDe6fQu54dM1jseKB3ikHbj+nbI8pU/aY5Yd5Z0Yohdc7eEEH7ozwYUuDIBZ1IQL++kSz7P1EQeFsDEEgxOol0/QaCVAGwROLncJS/MyHyUA1LnIuUM3sP4jhUVaquaBZYxRt/eeVy35YWk8Z0BItvSS+pvZPvuiZd3U2GitIUMucqUvXjd16n3NLtTRWTPW4W2tn+d5H3+U4YO+H3/J3zL7P7QO79C/xhKfUp2I3gO9t4QwBrlRFXBLsqU5f3w+R7UneyZ2e41ZEii6bADWDT2fXGyfDpngm+0mmkU+4RJ6cxs8rr3RMM0hOc4=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(261223233116899003)(23010399003)(1800799024)(261102123227099003)(261026121527099003)(261021121427099003)(261022075727099003)(261022115727099003)(261021123027099003)(261009221227099003)(3023799007)(10067099003)(261009220027099003)(261009221727099003)(261009223027099003)(261009223327099003)(11063799006)(56012099006)(13003099007)(18002099003)(22082099003);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: CcdTyU4RjWRRl0Izc6VJQAE7w3Ley+x0E3IVzq3CKM/Sn/8b4z+v+7XeI8KxwOklwdmNvOSuLy7/j4TRUEeZNNyarCr4bEvjsXeXs6lgKRos1Hf5RMHiS+AaHLgi3xLrjcnpD/A1NMbRDeDywe83iIDdcFizBt7Oh8584eII7rcNSroXDGML1EkvIwSydx+Ci/VL3du/d0F/b9zL7i8apD5mks1npT0YVxJaxCczID54QyN7TXBPDFtBgpWkcmO7sOUgFQmysZ/8TC6SXA2eWaKVRSZ1rx03Rl+E2viwM087hzjY1ymyzjD2F79CiKR8EUNdaZoxjXmdEOilk1vUhA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS1PR08MB7585
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: CPH1EPF00000527.eurprd05.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: 8da61db2-dd18-4507-4a17-08df61b9d7ae
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|35042699022|376014|261223233116899003|82310400026|14060799003|22082099003|18002099003|10067099003|261021123027099003|261022075727099003|261021121427099003|261009221727099003|261009220027099003|261009223327099003|261009221227099003|261102123227099003|261022115727099003|261009223027099003|261026121527099003|56012099006|11063799006|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info: ylm8eh06WRR7j+VC4kOuStjyDxyrQLc1llZ3/DX/LGMhLo3/lR7+QbZif7NGeadUrif1yo3OojQQTiOzdxZwFXwTeg8MbLlQbHyiFKZtsHFOj05p8AFPp0WiQ+KZ4/DNolCkiTWPc5kL8jDvO3jchyN4pM3KZLTztBl9W1aQITS5OrYooSLcWUKRLHlLFfAvU/o3/oUcutQ5mQH4MkluX4nItOUu/JARqzhXn6VhB3F8Zv+yE8EJUhsM16U6DDBjd2JhcU8MgOpD8mBwk6VcA3uuUydonMzprSYrpeWFobv2gefpFCbQtclr4m4caD6mIB3Bbr7u2jD9unic9gdji98SqhzBZUu6CmSg4fn7OdSyBT/HLs7m/BY0Y/obPFh+72XiFvA7+we7obcgPAkSrm6FX03LyTQJOHkQTDHuwA8/EK/vOySBdyEUjkP4oSi6BDKTY/aImxIbU8+/mIwgJtE4Ik3ov67NTuJkPBq50RNqE/KV2A1uGI4dTVcDwhASYPTbyx2Ova4EHI92vwEQsE8ZB2kxoVqU35DppylwvMgPB0IwphwnZuJFp4CNEdue6dKjTlXVSalU7MGEiecJrqNqNNNA8GM6YcAIwm35lkELM7jsBNxOeYgdWelUzccWz0r0J5YlcdzYL9+XJyv5tQ==
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(35042699022)(376014)(261223233116899003)(82310400026)(14060799003)(22082099003)(18002099003)(10067099003)(261021123027099003)(261022075727099003)(261021121427099003)(261009221727099003)(261009220027099003)(261009223327099003)(261009221227099003)(261102123227099003)(261022115727099003)(261009223027099003)(261026121527099003)(56012099006)(11063799006)(13003099007)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: hYDDUf4UHLCzpmCVHwVW5fqcWVzHGhdIryG4w50te3kQLFzfpRvcbEMyqDlcU2WHCqoBbHuikU7RxoG2f1XhUlazWna+wNqur5DkSyOgxSXo1yFGL2lKjxv2NCHKjAMnWp8CWW/rxlwdPLOoTz1mKe9NX62FIKxzy7++o6PbrW2SlLOQqOaCr1i732ZkJ/UfwSlQMzGLRAjoLVNp2U0Xtm8gmGxFufP7I+lf+GHQQGnArBtcnIJOlRn420RDuebRaC+AipTAmnZWTLbPvSuSeVQuO0zTZUBVx8rGc4TER1vNUzViZzOAkgDmvtp9WDEvlEXLBnqXE7PVDf8hMXsT1Evn0/kc0bLi6Rp7vXXgC6Dl/T08Z1KDjUqDsaxphCf+p21qwXwDuhAOfdwz6n9NVa9E1qdD6ZsLz106IQcqT/4VVwPsfEkjHZ14dtiq9hkR
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 12:32:05.1694 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: de83578d-5911-4170-22a8-08df61b9eb3c
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: CPH1EPF00000527.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR08MB9782
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-21.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,NUMERIC_HTTP_ADDR,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> wget -o, now in next, writes a download to a block device as it arrives.
> This series adds -d gz|zstd, which decompresses on the way, onto a
> block device or into memory (-d none keeps the data as is), and
> zstdwrite, the zstd counterpart of gzwrite. A compressed disk image can
> then go from the server to the disk without staging the whole image in
> RAM.
>
> Patch 1 widens wget_info->file_size to u64. Patch 2 lets the stream sink
> write to memory, with the output reserved in LMB as for any download.
> Patches 3 and 4 add gzip and zstd decoding to the sink, behind
> STREAM_SINK_GZIP and STREAM_SINK_ZSTD, both off by default. Patches 5
> and 6 add wget -d and zstdwrite.
>
> Tested on a Helios4 (Armada 388, 32-bit, 2 GiB RAM, 1 GbE, SATA HDD)
> with a 600 MiB disk image; the size in brackets is that of the file
> downloaded, times in seconds, CRC32 of the result as expected in every
> case:
>
>                                wget -d    wget -d -o    wget to RAM,
>                                to RAM     to disk       then write
>   none (600 MiB)                 7.5        18.8          29.7
>   gzip -6 (175.6 MiB)           10.6        22.4          25.8
>   zstd -3 (156.7 MiB)           15.3        27.2          27.6
>   zstd -3 --long=29 (139.7 MiB) 14.6        26.5          26.8
>
> For gzip, the middle column is
>
>   wget -d gz -o scsi 0 -s 40000000 http://192.168.1.6/ub-test/w29.img.gz
>
> and the last one the sum of
>
>   wget 0x10000000 http://192.168.1.6/ub-test/w29.img.gz
>   gzwrite scsi 0 0x10000000 ${filesize} 100000 40000000
>
> with zstdwrite in place of gzwrite for zstd, and for none
>
>   wget 0x10000000 http://192.168.1.6/ub-test/w29.img
>   scsi write 0x10000000 0x200000 0x12c000
>
> Also on the Helios4: wget -d gz and -d zstd twice to one address and
> onto a partition at an offset, CRC32 as expected; output into U-Boot's
> own memory refused.
>
> Each commit builds for sandbox, sandbox64_lwip and qemu_arm (32-bit,
> lwIP); ut lib lib_test_sink_{blk,mem,gzip,zstd} and ut cmd
> cmd_test_zstdwrite pass.
>
> The unit tests do not cover a zstd window from LMB, nor wget -d itself:
> the HTTP responder of sandbox's lwIP tests (test/dm/lwip_ipv6.c) returns
> a fixed 9-byte body, so it cannot serve a compressed file. The board
> tests above cover both.
>
> Signed-off-by: Igor Velkov <iav@iav.lv>
> ---
> Igor Velkov (6):
>       net: lwip: wget: keep the download size in 64 bits
>       lib: stream_sink: write to memory
>       lib: stream_sink: decompress gzip
>       lib: stream_sink: decompress zstd
>       cmd: lwip: wget: decompress while downloading
>       cmd: add zstdwrite
>
>  cmd/Kconfig                 |  16 +-
>  cmd/Makefile                |   1 +
>  cmd/lwip/wget.c             |  89 +++++++--
>  cmd/zstdwrite.c             | 115 ++++++++++++
>  configs/sandbox_defconfig   |   3 +-
>  doc/usage/cmd/wget.rst      |  44 ++++-
>  doc/usage/cmd/zstdwrite.rst |  77 ++++++++
>  include/net-common.h        |   2 +-
>  include/stream_sink.h       |  63 ++++++-
>  lib/Kconfig                 |  25 ++-
>  lib/stream_sink.c           | 443 +++++++++++++++++++++++++++++++++++++++++++-
>  net/lwip/wget.c             |   2 +-
>  test/cmd/Makefile           |   1 +
>  test/cmd/zstdwrite.c        | 104 +++++++++++
>  test/lib/stream_sink.c      | 341 +++++++++++++++++++++++++++++++++-
>  15 files changed, 1284 insertions(+), 42 deletions(-)
> ---
> base-commit: 1ee9117fd7025b47e53dbed378e7d583bc5710e8
> change-id: 20261211-b4-wget-unpack-b48a25f035d0
>
> Best regards,

Applied to u-boot-net branch for-next [1], thanks!

[1] https://git.u-boot-project.org/u-boot/custodians/u-boot-net/-/commits/for-next

[1/6] net: lwip: wget: keep the download size in 64 bits
      commit: 8750e3c7189d89eba1ba98b8c32149e62e9b6a64

[2/6] lib: stream_sink: write to memory
      commit: f90a4853c14576d2fa2cc17bd94854135d3aae93

[3/6] lib: stream_sink: decompress gzip
      commit: c067e740609097ac9d8666f83da676588a06b618

[4/6] lib: stream_sink: decompress zstd
      commit: 3640ded3fefdb37945a5b0ec60ba659f4897a921

[5/6] cmd: lwip: wget: decompress while downloading
      commit: 43e8ecf4c12fb7170f384e6971ee9534f640e5cc

[6/6] cmd: add zstdwrite
      commit: 9942f5e471bb7f66ab85ebc0e6c39534f6902d47

Best regards,
-- 
Jerome Forissier <jerome.forissier@arm.com>
