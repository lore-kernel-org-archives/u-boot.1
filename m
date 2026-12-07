Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51FE9606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 17:10:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=j4AhsVKL;
	dkim=pass (2048-bit key, unprotected) header.d=softathome1.onmicrosoft.com header.i=@softathome1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-softathome1-onmicrosoft-com header.b=lwSurKsf
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1E9D2606F0;
	Mon,  7 Dec 2026 17:10:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2w9jbQqejU8I; Mon,  7 Dec 2026 17:10:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1C9EC606D6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796663424;
	b=TaaioZ4hUNSXamjouHE8KaejgEiivAGiPZLzoVVQ08/rEK5tmU+86yHgsjzeJo9oieoX
	 0K2Hi+XS81S0wbKi65fXbm4kXJVHAi+YPEE99d6NuGvIlCV1qpqtGNfUi+4ncn+QUvU+h
	 HucNsT0B1ISuhMkmDWxh9JaCmaTs/r6zGyC+C+cJNKCirf5OcHgeOXwJdT240sW9pO28I
	 UAcn7X6BAs3/OVHnIqXR40SdPHNMhSrfv4cEojNAyc/+I/n9dCNpVDTSdJ3mKF6P342Gx
	 DLbJYV8LF4WewhYQBaTMMKiYGTHrBH/qeaQyqEM7G3DqqXG6kV5GcVNOCGmdeecYhUQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796663424;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Message-ID:Date:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=TIKI6kGfp7w5YxcuFpbbPSouIIxyTvSze3/aTTyf3vk=;
	b=pgC8n5+IX4fXNWYrI6IepVfT0PFrqXoJBFVnirGxog5kwc7zJEIcOEgyJjljrSRQCQlw
	 cxxPR0RA9P8EZhoTjO+9QWa7bTUwXRgsdwr19e/vTjFijTozJCf/11A0PXn24HLQQ/dFr
	 hiisHkEJ79Kp+R4st/G6xra72qrSShgNBCVBWHz8YfHNfH8WL1KIZ/ZoU9afmg+3V45Sm
	 KpFCBlAVLCZRvMhPvNUbMqey7aSjv7q65xSwwlGX8jDR9ugrf94TLkyqr77txszeGEj0o
	 kk8xySF6MadzALULK1CZavszxJwEe8nsUQEUrQlon+qgMbXQXYYiifYX0EbMoBAjS8Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796663424;
	bh=TIKI6kGfp7w5YxcuFpbbPSouIIxyTvSze3/aTTyf3vk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=j4AhsVKLXetHg/sUP/K6Y6q3jw+sgakgSZxsc3C6M0rxxI8RBkuaVOgNsPmzVdJ//
	 6b9T6teAfmja4Wep1qT0uN/rTZVoyiPCTaxDzJbb0pg4RxyKuHTN4XAv0HqLsZtZ1m
	 BYzlJxPtYsI+rB6Is+xCfD516puxCoZaVFR0wX8lrbxFMPQDWSiK5bmcjyaWNv8MkT
	 EEF8MCBoSCrBkR3V2LRxMSJunzh1P5Gy6m4nKo0+VQOVKqKHih/9Iv+fojr+OAuoeh
	 geOSlqqBv3jVOajwsNzO5mGADJYy1agSeKsOBakKacwni2ZkuVfptZxVSkXR7BJn7g
	 s/QNUpd0MM0qQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1C9EC606D6;
	Mon,  7 Dec 2026 17:10:24 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 9A0E436A
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:38:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8BF1480AB5
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:38:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8kjsPQmETJim for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 16:38:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 293A680A9A
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20a::4"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20a::4;
 helo=pr0p264cu014.outbound.protection.outlook.com;
 envelope-from=paul.henrys_ext@softathome.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=none (p=none dis=none)
 header.from=softathome.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=softathome1.onmicrosoft.com
 header.i=@softathome1.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-softathome1-onmicrosoft-com header.b=lwSurKsf
Received: from PR0P264CU014.outbound.protection.outlook.com
 (mail-francecentralazlp170120004.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20a::4])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 293A680A9A
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:37:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=softathome1.onmicrosoft.com; s=selector1-softathome1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TIKI6kGfp7w5YxcuFpbbPSouIIxyTvSze3/aTTyf3vk=;
 b=lwSurKsfhT3MJrF0B/YdQH2s5nQocVKR6Ha+XpnoccD87aG+959n+tdSZEtLfbREX8S8CPCEm0OEktG08zDKLF/68wpAHq5GdgFH6cIL2aWx947X5IL1vJbnt3o57bBJmCJCHP92NB0gSctiBuyEENd4KppecawQGFepHyD+PHWEdQuYSkioIt991PJDmKJVVzD7n/zxA9sbNtSWy2xg5n2DIDtpHOwwyApTSn1A7+qQa+9g6+Bn0GzjUtOd9sAHM0Oo/hxDa2O2XcNAOQZlDCBXNP8gZUBi8NUjJXwbSol1WwGXTaWwFhyDorYUalriIzrXB02foemWbnfGFmHRQg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=softathome.com;
Received: from PAZP264MB3119.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:1f2::23)
 by PASP264MB4662.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:434::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 16:37:51 +0000
Received: from PAZP264MB3119.FRAP264.PROD.OUTLOOK.COM
 ([fe80::5c56:6063:a2be:2a32]) by PAZP264MB3119.FRAP264.PROD.OUTLOOK.COM
 ([fe80::5c56:6063:a2be:2a32%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 16:37:51 +0000
Message-ID: <a23da6d0-9583-4095-8f08-57f472115345@softathome.com>
Date: Mon, 7 Dec 2026 17:37:50 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/1] binman: fit: skip empty data property for
 externally-provided images
To: David Lechner <dlechner@baylibre.com>
Cc: Quentin Schulz <quentin.schulz@cherry.de>,
 u-boot@lists.u-boot-project.org, alpernebiyasak@gmail.com,
 trini@konsulko.com, philippe.reynes@softathome.com
References: <20261120154737.110128-1-paul.henrys_ext@softathome.com>
 <20261120154737.110128-2-paul.henrys_ext@softathome.com>
 <3881a767-5c42-451e-9518-fc769018a2b9@cherry.de>
 <41c792ab-1166-4554-9cad-c790d7a766f2@softathome.com>
 <179609206382.3054856.12311993619038910509.b4-reply@b4>
Content-Language: en-US
From: Paul HENRYS <paul.henrys_ext@softathome.com>
Autocrypt: addr=paul.henrys_ext@softathome.com; keydata=
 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
In-Reply-To: <179609206382.3054856.12311993619038910509.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: PR1P264CA0140.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:2ce::8) To PAZP264MB3119.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:1f2::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PAZP264MB3119:EE_|PASP264MB4662:EE_
X-MS-Office365-Filtering-Correlation-Id: db8bf6c2-81d3-4a87-9d24-08df54806f61
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|10067099003|261021121427099003|261021123027099003|56012099006|261022075727099003|261026140227099003|261026121527099003|261022115727099003|261022105027099003|261009223027099003|261021135927099003|261028144727099003|261102123227099003|22082099003|18002099003|4143699003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: QdxKhxBijnA4KJGPndvHC5tm4vLx/1q49z7Jy0QRGq1StRPfOxeZggzOhibYH5s9BuVzvV0albyB3s3TF5XG46S9cQLHAa5K5RyRw8p903eKtgkazG0UoMOTzWAiH/ZQ0RdE3oTcvya7pv7cXmR7/ElGWGmfmz8JjlWgvSMhbhGLSE/EnwDIzbucWmSgScUyPBxu5Q7K92pt2mrUJckKK0a2zZ5R/phHoxEzR40SPX8LXv3vK5vHhnJN/mg7GpaKY1hwz+1Su0i/cvEqXDzY8kDoBDOrngKy+Q6CnxIYj9b6fZuO+ULYEEbESO2p7tLvJdRrY1hgcNWePWBC+ZQ37w+QxMYlCvGtfVzGMdQ1VhQ+RvTmG9p6dARXKpVvNSEKwUpBd4RE9gjfWeK/SPfSJx7+o/O1lyezVdFFOoQJEaCERaaj/CWqR16pAnlhiIpIqcGyXCG0dTguOV8Ow6c+Du4NyEXUJDIqgyr9x8TxH5Yo3Debs9eeRvilc6OvnNTCGDLsUELUl4dvcesM4VngB8k3CDL8wxoZAQWXDiUojKuhjOI6EO8x3yij2/+D5CybVvAw+oIMhzTx0YPdF2CP8QQk/T+B1rKK81DPAleqvKzXIHxgboB/h/Y8txx5Lpbdeadm6Fjpw+9GmZnrClY5u5kiBKI5rR0cLKgpfRWpF5s=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PAZP264MB3119.FRAP264.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(10067099003)(261021121427099003)(261021123027099003)(56012099006)(261022075727099003)(261026140227099003)(261026121527099003)(261022115727099003)(261022105027099003)(261009223027099003)(261021135927099003)(261028144727099003)(261102123227099003)(22082099003)(18002099003)(4143699003)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TXNmeWptajNNREl2VTdTVGVyTWlwdXBEeFFJenJzZmJGbldVY1JFVEZUN041?=
 =?utf-8?B?bFJFcm5JVUI1RWppVkVwVGMzV2VTcTZpa1VEVXVNRzViRkNoODQyNnA3RWlW?=
 =?utf-8?B?eVZxZnRla0c5MkpvSWlFTHVJMC9Hd01laGVFYlp1Vk1GZHpnai9LZ2svRUlu?=
 =?utf-8?B?bzlrUHd0T3pDd0Z6Z1dTanl3Q0xwNWQ4QlV6ZmdQVGdDTHVtemFwYlJkL012?=
 =?utf-8?B?d1Vnb2lTYm5RZVJqWFB1SlhMZXVyQ0VVTUl3VzcyTmttK1gwcDBwRE1ON0hI?=
 =?utf-8?B?L1hIY0tpaTBlR1pyZVNzZlhnczNyYkhqRGZLKzRWSjFUSUdrb2poS1hsSitC?=
 =?utf-8?B?M0hNRHhtNk00T3FZU0d2dzhTNk9wNUo1NGx0MmViL0dydUpHNjFEbktYckZO?=
 =?utf-8?B?QkYyYWlwd2cwVVExK3F3MklRdVJoRHJrbU51QXpYYlhWSVRTVy9XUnBkQ1BW?=
 =?utf-8?B?emtFMnNZcjExK1BEUUJOOGVobWREZUdIM2F5cEdkd0YvOXl3dnNGQWZqaWpj?=
 =?utf-8?B?d1VWRW5lRkMrZGE4c1FIWWl4MnB1d0RIWWdqMXdobEQwRktGVEdvRi9uU29G?=
 =?utf-8?B?azZ4bmh5bTRwYlM1QTJTMVVmQWpNZ1FBd3hkVzBRbU8xUjQ1VnJTdWFOSEZG?=
 =?utf-8?B?VXdyaEg2UjZScC9TZ0Z4S0VPM1dVSHJvb3RwVHo4Nm4zdTMzMWorbWVYSFNy?=
 =?utf-8?B?bUpsb3VoS2JGODdFRUFTbnlZbk9URzlPZ1FFUzFoTlBmNW5vaWFFOTR0OWVK?=
 =?utf-8?B?Wk0rTGhsanNCZDE4dGtzNjNJd0lpaUJ3Zkh3SVZMSC9UNWVhYnI1TEVadXRX?=
 =?utf-8?B?bnU2RllpVkdVTENPeHQvNFpTbUxlaFNYbHNTeFRGelp3WDRNZyt0NlhXdUkz?=
 =?utf-8?B?MVdtRzJBSWNlSWNSUmZ5OHJuR0xaamRFSEV5dnlaVkpnR1pGWXBnWXlwYlJN?=
 =?utf-8?B?MmNXQ0N0NENtUFpWc0VVRExsNFFDdmpTK3QraXdjSjdmY0VQdVhna2JzTWxD?=
 =?utf-8?B?dmNqNjJ5TkozQjRUSEcwVy93YkkyY2ptV0hQc0YrSkhWQ3dCTlM1K3RBMGps?=
 =?utf-8?B?S0N0cW1WYjZ3NFVMeGJ6SEMybmI2a1lEbWdNV0VlYXJrZ21Vbmk0S1ozQ2t3?=
 =?utf-8?B?amNISnVEamZyYnJpUE5NNk5jV0Z2WVNzZmNrSFprS2ZkN2UyUGFGclpEK2RB?=
 =?utf-8?B?ZmRQdjlEdk9jK0Nzb2hVdXFyWDN1WmhObExVQzJ6NDdiVHdVODJJQWhrT25x?=
 =?utf-8?B?U1JZUVhzLy9XZURmWC9UN2lTVG42NUdRaVNHdjJySmgrYjMvY3pUdlJqS0pE?=
 =?utf-8?B?QnVWdy9obGw4TUtlRC9RS0FDam1xTkluWisrOFZmMVNXRCtrdVBzTHRWNmk3?=
 =?utf-8?B?azNOTEVYNU54aEhiRjFtTzVJWUlMeExuTGFYL2FaTFJBVGlvL2N5VmcwbVM5?=
 =?utf-8?B?ZWIwUFdTSjkwRjhsN1crNVg4VmdwUWthUzIyNzBWQVJtTDlRa3JURVU2Sldk?=
 =?utf-8?B?SDcrOVBMeFFOWThOd1dIR1V1UlVqTE56TG5xamVWRDVicllqbWtudDdPcmtY?=
 =?utf-8?B?NERxK1JIbjJXdlc4dWNuK25pZlpQeXZVMzFQMG42V2ZMeVkxM21CU2xCZk5T?=
 =?utf-8?B?SDJUam81MFMrQzBqbjR3VFYrRFNpekpDaWd6OEdrRGxGQm5BaHFQQklqKzNw?=
 =?utf-8?B?M09NNHY1QTJYVVk5ZWdiZTRIZ3o1L0RZY2h3bUw0YTJ1eFFjTTRhcVpxMWR4?=
 =?utf-8?B?K3gxNVhaR3Jic1J4UElBV1ZVbW40YkVOM1V5Tm9BQjNUanZMbjQ1WjZLVjdv?=
 =?utf-8?B?L2VOVDkvQi9LOGdLWU85WEJPblhQTEIxYm0wcXltRDUreUJZNFpBOGdkdHZQ?=
 =?utf-8?B?c1VoYWdEZjIzYWdzYWEydSsxYkdESWZ6V3VBUVVKRGVBcWxaYlZUMUphUUo3?=
 =?utf-8?B?cVZ3TmRKUXpnR2RSVUlLd0FGOFozcGZMcEhEV2l5NUFLVWhqZUljWHBVQk9D?=
 =?utf-8?B?UGNnek5Yc1ZPd3NEaGQwRy80T04wczRjcjQ3TGYxU3ZwYVI2RFYwZTExUlJl?=
 =?utf-8?B?OUtZVmF5Y2xjUkFISzRaRXRxSDdQUzRXb3FzNmY3NXR2V0NpZWtYUWVhcnBS?=
 =?utf-8?B?dzVtZjI3TS9COGMyc2czdWtBYkdOU3llVCtnTGJRemx1RW9pZ0ZpN3lkbWxH?=
 =?utf-8?B?WVgrZitTSllYM1Mwdlg4U2IvUVU3VUoxdGpCU3ZxZDA4SWFvM0FJeW83akRx?=
 =?utf-8?B?WHBjRExVNmplRmdpMnQ1WmRmVnE3WElyOWw5ZncreEhkTVdwMVdxYWdBME9a?=
 =?utf-8?B?K0pjb2I3QjA3R1Y0VEwrM3FXSU9rVlVyUmxSUTVOM3FCSDRlVjByYmEvWVBC?=
 =?utf-8?Q?4wR61wDEFPtzBFKc=3D?=
X-OriginatorOrg: softathome.com
X-MS-Exchange-CrossTenant-Network-Message-Id: db8bf6c2-81d3-4a87-9d24-08df54806f61
X-MS-Exchange-CrossTenant-AuthSource: PAZP264MB3119.FRAP264.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 16:37:51.3111 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: aa10e044-e405-4c10-8353-36b4d0cce511
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 759ySjh2fzpE6LpXosy6bRJ05WQHnJJmAp6u1NTRpg43BHmBXjXyw8vIaGsKCCWoClfbxr8FePNQ8p8pCxkSobxNTPyggA7QQ31LarsnHpI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PASP264MB4662
X-Mailman-Approved-At: Mon, 07 Dec 2026 17:10:22 +0000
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
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	LOTS_OF_MONEY,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi David,

On 01/12/2026 03:27, David Lechner wrote:
> This Mail comes from Outside of SoftAtHome: Do not answer, click links or=
 open attachments unless you recognize the sender and know the content is s=
afe.
>
> On 2026-11-23 18:21:14+01:00, Paul HENRYS wrote:
>> Hi Quentin,
>>
>> On 23/11/2026 10:41, Quentin Schulz wrote:
>>
>>> Hi Paul,
>>>
>>> On 11/20/26 4:47 PM, Paul HENRYS wrote:
>>>
>>> question: why suddenly the check on 'data' property?
>>>
>>> This seems like a different kind of fix, where we don't overwrite a dat=
a
>>> property already present in the FIT. I'm not even sure that's correct a=
s
>>> binman has support for replacing entries in an image, and I'm assuming
>>> it should change the content of the data property as well.
>> I was looking at something else and noticed an empty 'data' property was
>> added to the final FIT image generated by binman when using the property
>> data with "/incbin/" in the dts file passed to binman:
>>
>> /dts-v1/;
>> / {
>>       binman {
>>           fit {
>>               fit,external-offset =3D <0x1000>;
>>
>>               images {
>>                   my-image {
>>                       data =3D /incbin/("myfile.bin");
>>                   };
>>               };
>>           };
>>       };
>> };
>>
>> When generating a FIT with such a config file passed to binman, trying
>> to decompile the intermediate DTB with dtc generate the following error:
>> $ dtc -I dtb -O dts build/fit.itb
>> <stdout>: ERROR (duplicate_property_names): /images/fdt:data: Duplicate
>> property name
>> ERROR: Input tree has errors, aborting (use -f to force output)
>>
>> This being said, it might be that /incbin/ together with the data
>> property should not be used to generate FIT images with binman. When
>> using blob entry, the FIT image does not have the empty data property
>> when storing the data externally. Nonetheless, I am also not sure blob
>> entry should be used directly as mentioned in tools/binman/etype/blob.py=
.
> Given the way that the binman node is currently appended to the u-boot
> devicetree, using /incbin/ would mean that a copy of the kernel or whatev=
er
> myfile.bin is would end up in the u-boot devicetree. So I agree that we s=
hould
> not be doing that. A blob-ext (or blob) subnode with filename is the norm=
al way.
>
> So a fix could be to just not allow a data property in the first place.
> Something like:
>
> ---
> diff --git a/tools/binman/etype/fit.py b/tools/binman/etype/fit.py
> --- a/tools/binman/etype/fit.py
> +++ b/tools/binman/etype/fit.py
> @@ -32,11 +32,12 @@ class Entry_fit(Entry_section):
>
>       This calls mkimage to create a FIT (U-Boot Flat Image Tree) based o=
n the
>       input provided.
>
>       Nodes for the FIT should be written out in the binman configuration=
 just as
> -    they would be in a file passed to mkimage.
> +    they would be in a file passed to mkimage, except that image content=
s come
> +    from subnodes (e.g. ``blob-ext``), not a 'data' property.
>
>       For example, this creates an image containing a FIT with U-Boot SPL=
::
>
>           binman {
>               fit {
> @@ -600,10 +601,13 @@ class Entry_fit(Entry_section):
>               """
>               rel_path =3D node.path[len(base_node.path):]
>               in_images =3D rel_path.startswith('/images')
>               has_images =3D depth =3D=3D 2 and in_images
>               if has_images:
> +                if 'data' in node.props:
> +                    self._raise_subnode(node, "'data' property not suppo=
rted, "
> +                                        "use a subnode such as blob-ext"=
)
>                   # This node is a FIT subimage node (e.g. "/images/kerne=
l")
>                   # containing content nodes. We collect the subimage nod=
es and
>                   # section entries for them here to merge the content su=
bnodes
>                   # together and put the merged contents in the subimage =
node's
>                   # 'data' property later.
> ---
>
> With a test, of course.

Indeed, I actually missed that because I don't use the U-Boot device
tree with the binman node but have a dedicated device tree file to
generate images with binman. Anyway, I see your point and I will check
into this. Note that I observe a significant bigger memory usage (at
least with some of my big images) when switching from '/incbin/' to
blob-ext entries. I will also dig into this.
Thx for your feedback!

Regards,
Paul

>
> --
> David Lechner <dlechner@baylibre.com>
-- This message and any attachments herein are, unless otherwise stated, co=
nfidential, intended solely for the addressees and are SoftAtHome=E2=80=99s=
 ownership. Any unauthorized use, reproduction or dissemination is prohibit=
ed unless formaly agreed beforehand by the sender. If you are not the inten=
ded addressee of this message, please immediately delete it and all its att=
achments from your computer system and notify the sender. SoftAtHome reserv=
es the right to monitor all email communications through its networks. Any =
views or opinions presented are solely those of its author and do not neces=
sarily represent those of SoftAtHome. The internet cannot guarantee the int=
egrity of this message. SoftAtHome not shall be liable for the message if a=
ltered, changed or falsified. While we take all reasonable precautions to e=
nsure that viruses are not transmitted via emails, we recommend that you ta=
ke your own measures to prevent viruses from entering your computer system.=
 SoftAtHome is a French Soci=C3=A9t=C3=A9 Anonyme with a Board of Directors=
, having a capital of 6 450 699 Euros having its registered office located =
at 9-11 rue du d=C3=A9barcad=C3=A8re =E2=80=93 92700 =E2=80=93 Colombes =E2=
=80=93 France =E2=80=93 Tel + 33 (0)1 57 66 88 88 =E2=80=93 Fax + 33 (0)1 5=
7 66 88 89 - RCS Nanterre B 500 440 813 =E2=80=93 Intra-Community VAT: FR 0=
4500440813 -- Ce message et toutes les pi=C3=A8ces jointes qui y sont inclu=
ses sont, sauf indication contraire, confidentiels, destin=C3=A9s uniquemen=
t aux destinataires et sont la propri=C3=A9t=C3=A9 de SoftAtHome. Toute uti=
lisation non autoris=C3=A9e, reproduction ou diffusion est interdite, sauf =
accord formel pr=C3=A9alable de l'exp=C3=A9diteur. Si vous n'=C3=AAtes pas =
le destinataire pr=C3=A9vu de ce message, veuillez le supprimer imm=C3=A9di=
atement ainsi que toutes ses pi=C3=A8ces jointes de votre syst=C3=A8me info=
rmatique et en informer l'exp=C3=A9diteur. SoftAtHome se r=C3=A9serve le dr=
oit de surveiller toutes les communications par e-mail via ses r=C3=A9seaux=
. Les opinions exprim=C3=A9es dans ce message sont celles de leur auteur et=
 ne repr=C3=A9sentent pas n=C3=A9cessairement celles de SoftAtHome. L=E2=80=
=99Internet ne permettant pas d=E2=80=99assurer l=E2=80=99int=C3=A9grit=C3=
=A9 de ce message, SoftAtHome d=C3=A9cline toute responsabilit=C3=A9 =C3=A0=
 ce titre, dans l=E2=80=99hypoth=C3=A8se o=C3=B9 il aurait =C3=A9t=C3=A9 al=
t=C3=A9r=C3=A9, d=C3=A9form=C3=A9 ou falsifi=C3=A9. Par ailleurs et malgr=
=C3=A9 toutes les pr=C3=A9cautions prises pour =C3=A9viter la pr=C3=A9sence=
 de virus dans nos envois, nous vous recommandons de prendre, de votre c=C3=
=B4t=C3=A9, les mesures permettant d'assurer la non-introduction de virus d=
ans votre syst=C3=A8me informatique. SoftAtHome est une Soci=C3=A9t=C3=A9 A=
nonyme fran=C3=A7aise =C3=A0 Conseil d=E2=80=99Administration ayant un capi=
tal de 6 450 699 euros, dont le si=C3=A8ge social est situ=C3=A9 au 9-11 ru=
e du d=C3=A9barcad=C3=A8re - 92700 - Colombes - France - Tel + 33 (0)1 57 6=
6 88 88 - Fax + 33 (0)1 57 66 88 89 RCS Nanterre B 500 440 813 - TVA intrac=
ommunautaire : FR 04500440813
