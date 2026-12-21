Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 907C2606A31A
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 02:41:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=QcXWyWTI;
	dkim=pass (2048-bit key, unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256 header.s=selector1 header.b=ZZFqpl8K
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 64D2F4060E;
	Mon, 21 Dec 2026 02:41:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3nHPW0mJB4Yq; Mon, 21 Dec 2026 02:41:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6EFD6405E9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797820903;
	b=KXuQvKynX2EeUNI3TwzWCde+2z7S8MeWRo9209Xs1fFcYM2omvflP7fb790XJhEgGQjq
	 E54tTSQxrnCZrsPwXzd55BVOZwuMKH/m2BxAPaxCbdwAgkA/YoBKwGmaYti49aLNUYeyj
	 Y0oHDCgsX3r0veBH4oW8soqKudjhgQ0E3bIb8tgdYRqseZY+yQyCXrAvcxKo/bLRLR4ss
	 hDfbPyISNYYfRSnv3xLK/5p9NuvlsyVLvk9lT3V9JD3J+wHHoIBcAV+gBDhMo6+jsdUcc
	 tbfNGD3VdCD5EYWpxGYod/OI/f6z0OTF3/iMRcdD3i2pZ8CjNMk2ykMdxJWKm5yc6zA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797820903;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Type:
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
	bh=ZvXYiuWt2mwuOgzD5DdHX4CMYXEC5M1MFXeneokRUZY=;
	b=p8kV+nCdJphSMrs0jWiJJHTi4dSpTrEDf5oPdsd7ovMXF20uGjPyyleVNGjYTTdIuPui
	 pXj5zuHm62Odv8g+ErPP/N+v2rRuRoGz2hVqnt9fchovVMkGXaDAM6EC0EfADTTQ8XGU9
	 xMs5FmRCdXswqIkKGhyPoeXxGx+ArKHsQQzqNptd3T/DCrJTlBy0euV9d/3zqbVgQqbMn
	 la/o3AfTuXKaY17CUqCjvd4wGi/doWHST75/wzKeozrelaJQz5/Osr0Hg6mD3sQ+65nNt
	 95zkFAbRQmuaGIvr0zh1avSOl7X9b0RDHt2jsw5eFIFOm5xV/DyLjp7ApCxHBqwAKdA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797820903;
	bh=ZvXYiuWt2mwuOgzD5DdHX4CMYXEC5M1MFXeneokRUZY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=QcXWyWTIF/bzUpFRW4X1/ZUrDLMzHcP+GCT2HkgfOIrFClAAfq0JKsnr2skGtEAxS
	 nF2bKuU6l9NRFotnNFIVP9hMnXq3zHl1WTVD8hJjDHczB8WlMGiJHCz90Jbsl6w0Of
	 d1REANw0NAqFIg2U0dazCecV8PbBNVh0FRp2kx6aq+ae7P5+mgnIaeenq7xh4Od8xZ
	 o6aEb+BlsVcTVXse7uOeg8QC9zqZ2pOhwixBCvyt0awA6Fq00PXVsv9RrBFyTWgU5Z
	 pFI3FvPXShPQyQOIzAnBVh1zgPFdxrY8Xxb4DkyukRIi+4JkYCJtf7Ripvp4LeDcQN
	 EHK78wOx6p4hA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6EFD6405E9;
	Mon, 21 Dec 2026 02:41:43 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 2E6B9F3
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 02:41:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 1207360683
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 02:41:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5KhipINm8eLx for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 02:41:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4F179605F4
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::1;
 helo=db3pr0202cu003.outbound.protection.outlook.com;
 envelope-from=mikhail.kshevetskiy@genexis.eu; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=iopsys.eu
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256
 header.s=selector1 header.b=ZZFqpl8K
Received: from DB3PR0202CU003.outbound.protection.outlook.com
 (mail-northeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::1])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4F179605F4
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 02:41:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=iopsys.eu; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZvXYiuWt2mwuOgzD5DdHX4CMYXEC5M1MFXeneokRUZY=;
 b=ZZFqpl8Kq7/lzk+xv59XlKSF2yhN1xEqYNpx+czADBa//kjEzlBczT5iTv76w2dmveNu+Mw3MU52av9yHis53hasGG2FeU7Tf9PdGC7M16ujTvYownTiKcCiQZdA/lBhlz4aQ0Wb68Nz2LrWy2AWKYvbWW2PVoCh+tYv1GO2gxckc47Dfnfbwz7W85u6+sLDRtOExyiJ1wRnz7B+tDNP04oPFuZ1PsG9VMqtWcwN/E0Cv0jGgvb8C7hKZ5D6xwEXl9ej9wRFdt7TUV1xF50++wjvZHOoGS3Eq38/rjtSkif/y6dBx+7NWx/Y6TRWufdgqYIizNU4XFyE6NWa0YxSOA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=iopsys.eu;
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com (2603:10a6:10:49a::20)
 by AS8PR08MB9195.eurprd08.prod.outlook.com with HTTP via P2P;
 Mon, 21 Dec 2026 02:41:29 +0000
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc]) by DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc%3]) with mapi id 15.21.0709.015; Mon, 21 Dec 2026
 02:41:28 +0000
From: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
To: Tom Rini <trini@konsulko.com>, Stefan Roese <stefan.roese@mailbox.org>,
 James Hilliard <james.hilliard1@gmail.com>,
 Johan Jonker <jbx6244@gmail.com>, Rasmus Villemoes <rv@rasmusvillemoes.dk>,
 Patrice Chotard <patrice.chotard@foss.st.com>,
 u-boot@lists.u-boot-project.org, Harald Leschner <picohari@googlemail.com>
Cc: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
Subject: [PATCH 6/7] lwip: apps: http: add websocket support
Date: Mon, 21 Dec 2026 05:40:52 +0300
Message-ID: <20261221024114.1233525-7-mikhail.kshevetskiy@iopsys.eu>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221024114.1233525-1-mikhail.kshevetskiy@iopsys.eu>
References: <20261221024114.1233525-1-mikhail.kshevetskiy@iopsys.eu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: AM8P251CA0024.EURP251.PROD.OUTLOOK.COM
 (2603:10a6:20b:21b::29) To DU2PR08MB10037.eurprd08.prod.outlook.com
 (2603:10a6:10:49a::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DU2PR08MB10037:EE_|AS8PR08MB9195:EE_
X-MS-PublicTrafficType: Email
client-request-id: 57360e9c-c1c6-474f-8144-66a65ff1bbad
request-id: 20c1428e-cabc-45a1-6afb-08df5f0bea11
X-MS-Office365-Filtering-Correlation-Id: 20c1428e-cabc-45a1-6afb-08df5f0bea11
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|52116014|23010399003|1800799024|366016|11063799006|5023799004|56012099006|38350700014|260925021911599003|22082099003|18002099003|260925022911599003|260925021311599003|6133799003|3023799007|10067099003|261021135927099003|261021133027099003|261021123027099003|261021121427099003|261022113327099003|261022075727099003|261022115727099003|261022105027099003|261021130227099003|261009223027099003|261028144727099003|261026140227099003|261026130827099003|261026121527099003|261026135527099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: EyzQtEVCp0jnUeRy/7GUqFXfS5YrmQPDOcR7xYoXDbExi4TRaGSUTdjDt4HeDWXybV4AT/PFXDBVGNaFbVss3735bJFGD/hOb7R2xIQs7Y0FD2UrCfuMwvCS/J1RVWXYFJHlS/NNgX9tdHWz6zX9O740IJr9Km3QdZYjOfeSruqNqiNY2ynV8mM2bQ1s0PKf51wYR4SWUab7xY6uDtyJ0SX38PuUpv2ho9lJHjvQYii1O9tftwNbB3pzPObFLr19acQ07yTf+08UAmmWk61XMAQgdxvcsbeCvxg2WASX3m05BZa0EsQFHKINCOs8sU1jn89vMtSuKhbUu0xvvWNOfTEHMXD1OTQW8yb9OWiZ2lsCvGaknZF+ZWhr/gOWRRjIrYUb3tqzNDAKXfLWVbYjHzTe2u3AKZ2zgdcbCTyjVMV3MmdCGx7BJJKFtC0BrK6TEvFXYK/A3HEIGctVakan0BfdpWtOkmQ30ou3/qruM5vJTGRjgiQlLW1PWQI4WSolGY/pf/pOA3wzHhkKLh7WcEitOAFzkKSYsp1qo+JPCh1sfoYhgTSM6rrd8ydvMGyzeFOPl2/1213SPXWdySWucZLvL8RKWLu6ergW6rnJ4faw7dGkxTfP6zW9HRZGZDUFLZZnNYt+HQtoSsGP4NQWz5IdiuDpK6Pfz58j/S/8y0xMdzjzv4yKV0tV+i/VdfaI6QxLe0XZFNaje92aWBctMI6xVDAmuRRKY4NLXg9Qpc0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(52116014)(23010399003)(1800799024)(366016)(11063799006)(5023799004)(56012099006)(38350700014)(260925021911599003)(22082099003)(18002099003)(260925022911599003)(260925021311599003)(6133799003)(3023799007)(10067099003)(261021135927099003)(261021133027099003)(261021123027099003)(261021121427099003)(261022113327099003)(261022075727099003)(261022115727099003)(261022105027099003)(261021130227099003)(261009223027099003)(261028144727099003)(261026140227099003)(261026130827099003)(261026121527099003)(261026135527099003)(261102123227099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Y2ZweTVYc2ZUSU5uQlFZTE1Zc0hteWZvZU5iMlAxVnB4UUJTbGJ2cHFXYjhL?=
 =?utf-8?B?WC9TdWJ2SjRvMmNEdS9ybVV4anYrcUI0bStyc0hubmVmMzJpbjhzRE5iaGNn?=
 =?utf-8?B?VUVuZmlQUGZsd05tdU9FZE5NVG9NU1FsZjFNMmVTalg1SVlENUY2Zmo2VkFG?=
 =?utf-8?B?NndwRFB4NE01RHV3MVF5bFFwWGgwYnpQNVRtU3ZMUUo4aVdIV01JemhDY0Ew?=
 =?utf-8?B?ZnQzM0dDaCsvRmlMWitKVGw2OEJnaFJwOFFrTnB1OGJMSUdmSjVQMFBrdE1L?=
 =?utf-8?B?VkJRS2g1eFhTTWI0WEZkNzJIeGx4cVNmcUJ0ckdMNGpwdEFNZUtudmNzdXl1?=
 =?utf-8?B?N1pMaFhCT1RIUURrWkd1aWRYT1NFeWN3aW5xQkpyaW04UTZQZUJ5QnE1TlRp?=
 =?utf-8?B?VkhUaDdjeHVLcXlLL012ZCtJM3NXQ3AvRXdtUzZCclJNR050ZmxMQjdqZ0tn?=
 =?utf-8?B?dGdEcW1pR25yT2NjRUg0ejF0azlNNHJXV25tS29uRytuQWFodGl1RnpJeHd3?=
 =?utf-8?B?MlNzOGNuWDVMWjlBZCtMUzhRc0wxTnBzOHQ0bENEZFY5eGVlVWJ6V1B5a1dZ?=
 =?utf-8?B?cFpod1llUGs2Qjh2bVVpUHMzMjJtUGRzUmFzcm5yRGpDTlczWGdnc2g5UU5h?=
 =?utf-8?B?Q1ZxcDQ1bE4wQmY3V1EyMjJ0c2Q5Q0lwVXEwazJJM3lwZ2pBVGhMWm5jZzgx?=
 =?utf-8?B?dHVHbk5Mc3MzTjB3eTd5aUEwSWhFd3h4aTg0b0l2Yk9iNFNtZ09QT2xOSVN3?=
 =?utf-8?B?TStEeG1sWVdubTNuYjhyNmVuTDJqNHMwUWd3UWVyWmFCNjBKR2N1eUNCdVF6?=
 =?utf-8?B?bm8rZkpTQTV3VVNPYkhYTDQvZnY1b3VGb21YRW9OZCt6Y1gyU1FKU2RDejdI?=
 =?utf-8?B?Tm1QOFp5MTR1enhBMm5BUDJDT0Z4RkJ5MTE3WkUyS2QxV1dzdlhYeVMreHlj?=
 =?utf-8?B?LzdHVG4yOGlrM3Y1SktyR3pMS05QaXhjeGJuTjArZk90RkoxTWZuRzRHeDVn?=
 =?utf-8?B?V3NrNktRNDB1TVZMaHN5VHZzeWtoMlI0eXVRelpDVnd3cnRvOVFSRWhmaE1n?=
 =?utf-8?B?cUNTV3dSckhYL25JMklRVkFXSFRsNEV4LzU4QkowbjJSSExyZDVGa1FiR0dZ?=
 =?utf-8?B?UGd1RldZVW1lUVNNNE5yQWY2eTJZcFE2RXV2eWJvc0d0QnJvb3NIenlSbFJU?=
 =?utf-8?B?NytmMFdlL3B5UjczOWUxcUY4WjFOZzhxQkYyTVJmQWoxaTlHOGgvdW1WK1RB?=
 =?utf-8?B?Nzh3MEFzQW9SbXZSN0hYbkQ4Qjlpc0twN1BYWmNUeGJ1NGFPWFBhNytpOWZX?=
 =?utf-8?B?UkcreDluWmNBQThuNWlEdmFyVW5STys5WGJ1MnJnejJaamhHMUZ1SFliWkZH?=
 =?utf-8?B?d1BHR29jWVd6ZGE5eEtVSkpmZDA4aXZ0bGlIc0h6Zm1jV3lsYUNmaVU1NTlW?=
 =?utf-8?B?RmNqMHJQOHFyVlZxdk1DWldzOE9OY1hiK3lTYkppTU50bjA3VVhGa3NlbnRG?=
 =?utf-8?B?RHdrNlFPQTVQM0NENTYzK1dFWEZKOUIyWW4xVEZGSno0MmVIOEEwY0NveEN4?=
 =?utf-8?B?MEFNZTV2ekdUUGEweXVSdjVma3ZQckVZNVd0ZDdwUHMzV1RCbWtySDJoOWpN?=
 =?utf-8?B?WEU1U0FtK1hnOXRHenZxb3U0ZU5tNi9YYk1uN1gvRlovVEV2bGMrNlZzcUs5?=
 =?utf-8?B?V0RyMzJiSHZYdWNEQjZhWE1Jcm1adTJweStlcWZ0OGJtdWZielhORWFIeXIr?=
 =?utf-8?B?VGJ6a0ttT1JsdTVhbEx1c0N2R2E3TW0xbXFVZlpRNFlZNHIxSlp3VjNaSUlE?=
 =?utf-8?B?QmZsWEVobkRJTStaV0xNTVYwMlFRc2tTNEF3K0Q4eFBwdmxVVFg1bG1nVmlP?=
 =?utf-8?B?WE5vRUtmSXlBTjZKRWhkemxEMG9oUWJTZ0dZM3RGL2x3SXlRMlIyN292VVBD?=
 =?utf-8?B?bDN5cnFxVXYyYUh4WmwwTVhVVlB3T0xLbWFVNFMwU0xxbVVUQlUwWjIxYk43?=
 =?utf-8?B?RmR0Rk5kdDJCVXgzWjlJMnFIay8vY0c5d2NycEMxb3NpdFQxTytXSys4N084?=
 =?utf-8?B?Y1FJN2MveUFRNFVSaXp2MFIybFRZWFFtZzlUa3VPUFdrcHRSVU1jVHFwL0Jz?=
 =?utf-8?B?SnRZZlI1TzFHYUovSDN5UVF6dWttYnpHa1hZejRLRG82eVBkRDNnOEJUMzdZ?=
 =?utf-8?B?OWhuWHZnNFc0UUdlQ0JxQjlyd25Wd2dBT0RaYzRpWFlwckZYZTRPbmpSNGJX?=
 =?utf-8?B?V3VRdW0rU2JSOVdWU3Y4MmNrR09ZSDVJV2kyWVVFS3pxVk1aRy84bWgzUkZ4?=
 =?utf-8?B?ZWV0cC9OTGxnWm1EMUVFL3ZUUzQ5WWgxVUZzM0xPWGZyMWVESGtqcGtGQ3JD?=
 =?utf-8?Q?yxI8fPxv+QLc+GiI=3D?=
X-OriginatorOrg: iopsys.eu
X-MS-Exchange-CrossTenant-Network-Message-Id: 20c1428e-cabc-45a1-6afb-08df5f0bea11
X-MS-Exchange-CrossTenant-AuthSource: DU2PR08MB10037.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 02:41:28.8643 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8d891be1-7bce-4216-9a99-bee9de02ba58
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: z0wRFnHDaPodGvijG23+y1f+6AbvLrOAylixL1Sph1fHbgH0+1/dzHOQf3bMoI9bNhXtktI0/M9M1Lk9JjXiiL14bLH6+SgcHjazkG/imvA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR08MB9195
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Based on Harald Leschner (DK6YF) work but highly reworked:
 * adapted for U-Boot
 * fixed bug with ws_state clearing (thus memory was leaked and
   opened connections was not properly closed)
 * better and more correct conrol/data frame receiving
 * support of messages splitted on several frames
 * WebSocket API was changed to correctly support single
   message parts

Original Harald Leschner work can be found at
  https://github.com/picohari/lwip/commit/dfbeb4ccb8e8dcf657ac7235afcd09c334ec235a

Signed-off-by: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
---
 lib/lwip/Makefile                             |   1 +
 lib/lwip/lwip/src/apps/http/base64.c          | 134 ++++
 lib/lwip/lwip/src/apps/http/base64.h          |  27 +
 lib/lwip/lwip/src/apps/http/httpd.c           | 607 +++++++++++++++++-
 lib/lwip/lwip/src/core/def.c                  |  16 +-
 lib/lwip/lwip/src/include/lwip/apps/httpd.h   |  49 ++
 .../lwip/src/include/lwip/apps/httpd_opts.h   |   8 +-
 lib/lwip/u-boot/lwipopts.h                    |   3 +
 net/lwip/Kconfig                              |   4 +
 9 files changed, 844 insertions(+), 5 deletions(-)
 create mode 100644 lib/lwip/lwip/src/apps/http/base64.c
 create mode 100644 lib/lwip/lwip/src/apps/http/base64.h

diff --git a/lib/lwip/Makefile b/lib/lwip/Makefile
index bd1d21a2d12..0f1cb19644b 100644
--- a/lib/lwip/Makefile
+++ b/lib/lwip/Makefile
@@ -16,6 +16,7 @@ obj-y += \
 	lwip/src/apps/http/httpd.o \
 	lwip/src/apps/http/fs.o \
 	lwip/src/apps/http/fsdata.o \
+	lwip/src/apps/http/base64.o \
 	lwip/src/apps/sntp/sntp.o \
 	lwip/src/apps/tftp/tftp.o \
 	lwip/src/core/altcp_alloc.o \
diff --git a/lib/lwip/lwip/src/apps/http/base64.c b/lib/lwip/lwip/src/apps/http/base64.c
new file mode 100644
index 00000000000..c3ea0076bb9
--- /dev/null
+++ b/lib/lwip/lwip/src/apps/http/base64.c
@@ -0,0 +1,134 @@
+/*********************************************************************
+* Filename:   base64.c
+* Author:     Brad Conte (brad AT bradconte.com)
+* Copyright:
+* Disclaimer: This code is presented "as is" without any guarantees.
+* Details:    Implementation of the Base64 encoding algorithm.
+*********************************************************************/
+
+/*************************** HEADER FILES ***************************/
+#include <stdlib.h>
+#include "base64.h"
+
+/****************************** MACROS ******************************/
+#define NEWLINE_INVL 76
+
+/**************************** VARIABLES *****************************/
+// Note: To change the charset to a URL encoding, replace the '+' and '/' with '*' and '-'
+static const BYTE charset[]={"ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"};
+
+/*********************** FUNCTION DEFINITIONS ***********************/
+BYTE revchar(char ch)
+{
+	if (ch >= 'A' && ch <= 'Z')
+		ch -= 'A';
+	else if (ch >= 'a' && ch <='z')
+		ch = ch - 'a' + 26;
+	else if (ch >= '0' && ch <='9')
+		ch = ch - '0' + 52;
+	else if (ch == '+')
+		ch = 62;
+	else if (ch == '/')
+		ch = 63;
+
+	return(ch);
+}
+
+size_t base64_encode(const BYTE in[], BYTE out[], size_t len, int newline_flag)
+{
+	size_t idx, idx2, blks, blk_ceiling, left_over, newline_count = 0;
+
+	blks = (len / 3);
+	left_over = len % 3;
+
+	if (out == NULL) {
+		idx2 = blks * 4 ;
+		if (left_over)
+			idx2 += 4;
+		if (newline_flag)
+			idx2 += len / 57;   // (NEWLINE_INVL / 4) * 3 = 57. One newline per 57 input bytes.
+	}
+	else {
+		// Since 3 input bytes = 4 output bytes, determine out how many even sets of
+		// 3 bytes the input has.
+		blk_ceiling = blks * 3;
+		for (idx = 0, idx2 = 0; idx < blk_ceiling; idx += 3, idx2 += 4) {
+			out[idx2]     = charset[in[idx] >> 2];
+			out[idx2 + 1] = charset[((in[idx] & 0x03) << 4) | (in[idx + 1] >> 4)];
+			out[idx2 + 2] = charset[((in[idx + 1] & 0x0f) << 2) | (in[idx + 2] >> 6)];
+			out[idx2 + 3] = charset[in[idx + 2] & 0x3F];
+			// The offical standard requires a newline every 76 characters.
+			// (Eg, first newline is character 77 of the output.)
+			if (((idx2 - newline_count + 4) % NEWLINE_INVL == 0) && newline_flag) {
+				out[idx2 + 4] = '\n';
+				idx2++;
+				newline_count++;
+			}
+		}
+
+		if (left_over == 1) {
+			out[idx2]     = charset[in[idx] >> 2];
+			out[idx2 + 1] = charset[(in[idx] & 0x03) << 4];
+			out[idx2 + 2] = '=';
+			out[idx2 + 3] = '=';
+			idx2 += 4;
+		}
+		else if (left_over == 2) {
+			out[idx2]     = charset[in[idx] >> 2];
+			out[idx2 + 1] = charset[((in[idx] & 0x03) << 4) | (in[idx + 1] >> 4)];
+			out[idx2 + 2] = charset[(in[idx + 1] & 0x0F) << 2];
+			out[idx2 + 3] = '=';
+			idx2 += 4;
+		}
+	}
+
+	return(idx2);
+}
+
+size_t base64_decode(const BYTE in[], BYTE out[], size_t len)
+{
+	size_t idx, idx2, blks, blk_ceiling, left_over;
+
+	if (in[len - 1] == '=')
+		len--;
+	if (in[len - 1] == '=')
+		len--;
+
+	blks = len / 4;
+	left_over = len % 4;
+
+	if (out == NULL) {
+		if (len >= 77 && in[NEWLINE_INVL] == '\n')   // Verify that newlines where used.
+			len -= len / (NEWLINE_INVL + 1);
+		blks = len / 4;
+		left_over = len % 4;
+
+		idx = blks * 3;
+		if (left_over == 2)
+			idx ++;
+		else if (left_over == 3)
+			idx += 2;
+	}
+	else {
+		blk_ceiling = blks * 4;
+		for (idx = 0, idx2 = 0; idx2 < blk_ceiling; idx += 3, idx2 += 4) {
+			if (in[idx2] == '\n')
+				idx2++;
+			out[idx]     = (revchar(in[idx2]) << 2) | ((revchar(in[idx2 + 1]) & 0x30) >> 4);
+			out[idx + 1] = (revchar(in[idx2 + 1]) << 4) | (revchar(in[idx2 + 2]) >> 2);
+			out[idx + 2] = (revchar(in[idx2 + 2]) << 6) | revchar(in[idx2 + 3]);
+		}
+
+		if (left_over == 2) {
+			out[idx]     = (revchar(in[idx2]) << 2) | ((revchar(in[idx2 + 1]) & 0x30) >> 4);
+			idx++;
+		}
+		else if (left_over == 3) {
+			out[idx]     = (revchar(in[idx2]) << 2) | ((revchar(in[idx2 + 1]) & 0x30) >> 4);
+			out[idx + 1] = (revchar(in[idx2 + 1]) << 4) | (revchar(in[idx2 + 2]) >> 2);
+			idx += 2;
+		}
+	}
+
+	return(idx);
+}
\ No newline at end of file
diff --git a/lib/lwip/lwip/src/apps/http/base64.h b/lib/lwip/lwip/src/apps/http/base64.h
new file mode 100644
index 00000000000..61e94455285
--- /dev/null
+++ b/lib/lwip/lwip/src/apps/http/base64.h
@@ -0,0 +1,27 @@
+/*********************************************************************
+* Filename:   base64.h
+* Author:     Brad Conte (brad AT bradconte.com)
+* Copyright:
+* Disclaimer: This code is presented "as is" without any guarantees.
+* Details:    Defines the API for the corresponding Base64 implementation.
+*********************************************************************/
+
+#ifndef BASE64_H
+#define BASE64_H
+
+/*************************** HEADER FILES ***************************/
+#include <stddef.h>
+
+/**************************** DATA TYPES ****************************/
+typedef unsigned char BYTE;             // 8-bit byte
+
+/*********************** FUNCTION DECLARATIONS **********************/
+// Returns the size of the output. If called with out = NULL, will just return
+// the size of what the output would have been (without a terminating NULL).
+size_t base64_encode(const BYTE in[], BYTE out[], size_t len, int newline_flag);
+
+// Returns the size of the output. If called with out = NULL, will just return
+// the size of what the output would have been (without a terminating NULL).
+size_t base64_decode(const BYTE in[], BYTE out[], size_t len);
+
+#endif   // BASE64_H
\ No newline at end of file
diff --git a/lib/lwip/lwip/src/apps/http/httpd.c b/lib/lwip/lwip/src/apps/http/httpd.c
index d92b16386a6..86b18f96a4d 100644
--- a/lib/lwip/lwip/src/apps/http/httpd.c
+++ b/lib/lwip/lwip/src/apps/http/httpd.c
@@ -146,6 +146,57 @@
 #define HTTP_DATA_TO_SEND_CONTINUE 1
 #define HTTP_NO_DATA_TO_SEND       0
 
+#if LWIP_HTTPD_SUPPORT_WEBSOCKET
+
+#define SHA1_BLOCK_SIZE            20 // SHA1 outputs a 20 byte digest
+
+#include "base64.h"
+#include "u-boot/sha1.h"
+
+static const char WS_HEADER[] = "Upgrade: websocket" CRLF;
+static const char WS_GUID[]   = "258EAFA5-E914-47DA-95CA-C5AB0DC85B11";
+static const char WS_KEY[]    = "Sec-WebSocket-Key: ";
+static const char WS_RSP[]    = "HTTP/1.1 101 Switching Protocols" CRLF \
+                                "Upgrade: websocket" CRLF \
+                                "Connection: Upgrade" CRLF \
+                                "Sec-WebSocket-Accept: ";
+
+/* base64 encoded key length */
+#define WS_BASE64_LEN        29
+
+/* Response buffer length */
+#define WS_RSP_LEN           (sizeof(WS_RSP) + sizeof(CRLF CRLF) - 2 + WS_BASE64_LEN)
+
+/* WebSocket timeout: X*(HTTPD_POLL_INTERVAL), default is 10*4*500ms = 20s */
+#ifndef WS_TIMEOUT
+#define WS_TIMEOUT           10
+#endif
+
+struct websocket_frame_state {
+  int type;
+  int offset;
+  int expected_bytes;
+  u8_t mask[4];
+};
+
+struct websocket_state {
+  struct websocket_state* next;
+  struct altcp_pcb* pcb;
+  int ws_close;
+  struct websocket_frame_state ctrl_state;
+  struct websocket_frame_state data_state;
+  int buf_len;
+  u8_t buf[14];
+};
+
+/* Callback functions */
+static tWsHandler httpd_websocket_cb = NULL;
+static tWsOpenHandler httpd_websocket_open_cb = NULL;
+static tWsCloseHandler httpd_websocket_close_cb = NULL;
+/* List of active WebSocket connections */
+static struct websocket_state* websocket_connections = NULL;
+#endif /* LWIP_HTTPD_SUPPORT_WEBSOCKET */
+
 typedef struct {
   const char *name;
   u8_t shtml;
@@ -245,6 +296,10 @@ struct http_state {
   struct fs_file file_handle;
   struct fs_file *handle;
   const char *file;       /* Pointer to first unsent byte in buf. */
+#if LWIP_HTTPD_SUPPORT_WEBSOCKET
+  u8_t is_websocket;
+  struct websocket_state* ws_state;
+#endif /* LWIP_HTTPD_SUPPORT_WEBSOCKET */
 
   struct altcp_pcb *pcb;
 #if LWIP_HTTPD_SUPPORT_REQUESTLIST
@@ -294,6 +349,11 @@ LWIP_MEMPOOL_DECLARE(HTTPD_SSI_STATE, MEMP_NUM_PARALLEL_HTTPD_SSI_CONNS, sizeof(
 #define HTTP_FREE_SSI_STATE(x)  LWIP_MEMPOOL_FREE(HTTPD_SSI_STATE, (x))
 #define HTTP_ALLOC_SSI_STATE()  (struct http_ssi_state *)LWIP_MEMPOOL_ALLOC(HTTPD_SSI_STATE)
 #endif /* LWIP_HTTPD_SSI */
+#if LWIP_HTTPD_SUPPORT_WEBSOCKET
+LWIP_MEMPOOL_DECLARE(HTTPD_WEBSOCKET_STATE, MEMP_NUM_PARALLEL_HTTPD_WEBSOCKET_CONNS, sizeof(struct websocket_state), "HTTPD_WEBSOCKET_STATE")
+#define HTTP_FREE_WEBSOCKET_STATE(x)  LWIP_MEMPOOL_FREE(HTTPD_WEBSOCKET_STATE, (x))
+#define HTTP_ALLOC_WEBSOCKET_STATE()  (struct http_websocket_state *)LWIP_MEMPOOL_ALLOC(HTTPD_WEBSOCKET_STATE)
+#endif /* LWIP_HTTPD_SUPPORT_WEBSOCKET */
 #define HTTP_ALLOC_HTTP_STATE() (struct http_state *)LWIP_MEMPOOL_ALLOC(HTTPD_STATE)
 #define HTTP_FREE_HTTP_STATE(x) LWIP_MEMPOOL_FREE(HTTPD_STATE, (x))
 #else /* HTTPD_USE_MEM_POOL */
@@ -303,6 +363,10 @@ LWIP_MEMPOOL_DECLARE(HTTPD_SSI_STATE, MEMP_NUM_PARALLEL_HTTPD_SSI_CONNS, sizeof(
 #define HTTP_ALLOC_SSI_STATE()  (struct http_ssi_state *)mem_malloc(sizeof(struct http_ssi_state))
 #define HTTP_FREE_SSI_STATE(x)  mem_free(x)
 #endif /* LWIP_HTTPD_SSI */
+#if LWIP_HTTPD_SUPPORT_WEBSOCKET
+#define HTTP_ALLOC_WEBSOCKET_STATE()  (struct websocket_state *)mem_malloc(sizeof(struct websocket_state))
+#define HTTP_FREE_WEBSOCKET_STATE(x)  mem_free(x)
+#endif /* LWIP_HTTPD_SUPPORT_WEBSOCKET */
 #endif /* HTTPD_USE_MEM_POOL */
 
 static err_t http_close_conn(struct altcp_pcb *pcb, struct http_state *hs);
@@ -311,6 +375,11 @@ static err_t http_find_file(struct http_state *hs, const char *uri, int is_09);
 static err_t http_init_file(struct http_state *hs, struct fs_file *file, int is_09, const char *uri, u8_t tag_check, char *params);
 static err_t http_poll(void *arg, struct altcp_pcb *pcb);
 static u8_t http_check_eof(struct altcp_pcb *pcb, struct http_state *hs);
+#if LWIP_HTTPD_SUPPORT_WEBSOCKET
+static err_t httpd_websocket_send_close(struct altcp_pcb *pcb);
+static void httpd_websocket_add_connection(struct websocket_state *ws);
+static void httpd_websocket_remove_connection(struct websocket_state *ws);
+#endif /* LWIP_HTTPD_SUPPORT_WEBSOCKET */
 #if LWIP_HTTPD_FS_ASYNC_READ
 static void http_continue(void *connection);
 #endif /* LWIP_HTTPD_FS_ASYNC_READ */
@@ -543,6 +612,14 @@ http_state_free(struct http_state *hs)
   if (hs != NULL) {
     http_state_eof(hs);
     http_remove_connection(hs);
+#if LWIP_HTTPD_SUPPORT_WEBSOCKET
+    if (hs->is_websocket && hs->ws_state) {
+      if (httpd_websocket_close_cb)
+        httpd_websocket_close_cb(hs->ws_state->pcb);
+      httpd_websocket_remove_connection(hs->ws_state);
+      HTTP_FREE_WEBSOCKET_STATE(hs->ws_state);
+    }
+#endif /* LWIP_HTTPD_SUPPORT_WEBSOCKET */
     HTTP_FREE_HTTP_STATE(hs);
   }
 }
@@ -627,6 +704,20 @@ http_close_or_abort_conn(struct altcp_pcb *pcb, struct http_state *hs, u8_t abor
 
   http_state_close_post(hs);
 
+  if (hs != NULL) {
+#if LWIP_HTTPD_SUPPORT_WEBSOCKET
+    if (hs->is_websocket)
+      httpd_websocket_send_close(pcb);
+#endif /* LWIP_HTTPD_SUPPORT_WEBSOCKET */
+
+    if (hs->req != NULL) {
+      /* this should not happen */
+      LWIP_DEBUGF(HTTPD_DEBUG, ("Freeing buffer (malformed request?)\n"));
+      pbuf_free(hs->req);
+      hs->req = NULL;
+    }
+  }
+
   altcp_arg(pcb, NULL);
   altcp_recv(pcb, NULL);
   altcp_err(pcb, NULL);
@@ -683,6 +774,15 @@ http_eof(struct altcp_pcb *pcb, struct http_state *hs)
     altcp_nagle_disable(pcb);
   } else
 #endif /* LWIP_HTTPD_SUPPORT_11_KEEPALIVE */
+#if LWIP_HTTPD_SUPPORT_WEBSOCKET
+  if (hs->is_websocket) {
+    struct websocket_state *ws = hs->ws_state;
+    http_state_eof(hs);
+    http_state_init(hs);
+    hs->is_websocket = 1;
+    hs->ws_state = ws;
+  } else
+#endif /* LWIP_HTTPD_SUPPORT_WEBSOCKET */
   {
     http_close_conn(pcb, hs);
   }
@@ -2043,6 +2143,67 @@ http_parse_request(struct pbuf *inp, struct http_state *hs, struct altcp_pcb *pc
     }
   }
 
+#if LWIP_HTTPD_SUPPORT_WEBSOCKET
+  /* Parse WebSocket request */
+  hs->is_websocket = 0;
+  if (lwip_strnistr(data, WS_HEADER, data_len)) {
+    LWIP_DEBUGF(HTTPD_DEBUG, ("WebSocket opening handshake\n"));
+    char *key_start = lwip_strnistr(data, WS_KEY, data_len);
+    if (key_start) {
+      key_start += sizeof(WS_KEY) - 1;
+      char *key_end = lwip_strnstr(key_start, CRLF, data_len);
+      if (key_end) {
+        char key[64];
+        int len = sizeof(char) * (key_end - key_start);
+        if ((len + sizeof(WS_GUID) < sizeof(key)) && (len > 0)) {
+          /* Allocate response buffer */
+          unsigned char *retval = mem_malloc(WS_RSP_LEN);
+          if (retval == NULL) {
+            LWIP_DEBUGF(HTTPD_DEBUG, ("Out of memory\n"));
+            return ERR_MEM;
+          }
+          unsigned char *retval_ptr;
+          retval_ptr = memcpy(retval, WS_RSP, sizeof(WS_RSP) - 1);
+          retval_ptr += sizeof(WS_RSP) - 1;
+
+          /* Concatenate key */
+          memcpy(key, key_start, len);
+          strlcpy(&key[len], WS_GUID, sizeof(key));
+          LWIP_DEBUGF(HTTPD_DEBUG, ("Resulting key: %s\n", key));
+
+          /* Get SHA1 */
+          int key_len = sizeof(WS_GUID) - 1 + len;
+          unsigned char sha1sum[SHA1_BLOCK_SIZE];
+          sha1_context ctx;
+          sha1_starts(&ctx);
+          sha1_update(&ctx, (unsigned char *) key, key_len);
+          sha1_finish(&ctx, sha1sum);
+
+          /* Base64 encode */
+          unsigned int olen = WS_BASE64_LEN;
+          olen = base64_encode(sha1sum, retval_ptr, SHA1_BLOCK_SIZE, 0);
+          if (olen >= 0) {
+            LWIP_DEBUGF(HTTPD_DEBUG, ("Base64 encoded: %s\n", retval_ptr));
+
+            /* Send response */
+            memcpy(&retval_ptr[olen], CRLF CRLF, sizeof(CRLF CRLF));
+            LWIP_DEBUGF(HTTPD_DEBUG, ("Sending:\n\r%s\n", retval));
+            altcp_write(pcb, retval, WS_RSP_LEN - 1, TCP_WRITE_FLAG_COPY);
+            hs->is_websocket = 1;
+          }
+          mem_free(retval);
+        } else {
+          LWIP_DEBUGF(HTTPD_DEBUG, ("Key overflow"));
+          return ERR_MEM;
+        }
+      }
+    } else {
+      LWIP_DEBUGF(HTTPD_DEBUG, ("error: malformed packet\n"));
+      return ERR_ARG;
+    }
+  }
+#endif /* LWIP_HTTPD_SUPPORT_WEBSOCKET */
+
   /* received enough data for minimal request? */
   if (data_len >= MIN_REQ_LEN) {
     /* wait for CRLF before parsing anything */
@@ -2133,7 +2294,30 @@ http_parse_request(struct pbuf *inp, struct http_state *hs, struct altcp_pcb *pc
           } else
 #endif /* LWIP_HTTPD_SUPPORT_POST */
           {
-            return http_find_file(hs, uri, is_09);
+#if LWIP_HTTPD_SUPPORT_WEBSOCKET
+            if (hs->is_websocket) {
+              struct websocket_state* ws = HTTP_ALLOC_WEBSOCKET_STATE();
+              if (ws) {
+                ws->pcb = pcb;
+                ws->ws_close = 0;
+                ws->buf_len = 0;
+                memset(&ws->ctrl_state, 0, sizeof(ws->ctrl_state));
+                memset(&ws->data_state, 0, sizeof(ws->data_state));
+                httpd_websocket_add_connection(ws);
+                hs->ws_state = ws;
+              } else {
+                /* No memory for websocket */
+                hs->is_websocket = 0;
+                return http_find_error_file(hs, 400);
+              }
+              if(httpd_websocket_open_cb)
+                httpd_websocket_open_cb(pcb, uri);
+              return ERR_OK; /* We handled this */
+            } else
+#endif /* LWIP_HTTPD_SUPPORT_WEBSOCKET */
+            {
+              return http_find_file(hs, uri, is_09);
+            }
           }
         }
       } else {
@@ -2524,7 +2708,11 @@ http_poll(void *arg, struct altcp_pcb *pcb)
     return ERR_OK;
   } else {
     hs->retries++;
-    if (hs->retries == HTTPD_MAX_RETRIES) {
+    u8_t timeout = HTTPD_MAX_RETRIES;
+#if LWIP_HTTPD_SUPPORT_WEBSOCKET
+    if (hs->is_websocket) timeout = WS_TIMEOUT;
+#endif /* LWIP_HTTPD_SUPPORT_WEBSOCKET */
+    if (hs->retries == timeout) {
       LWIP_DEBUGF(HTTPD_DEBUG, ("http_poll: too many retries, close\n"));
       http_close_conn(pcb, hs);
       return ERR_OK;
@@ -2546,6 +2734,395 @@ http_poll(void *arg, struct altcp_pcb *pcb)
   return ERR_OK;
 }
 
+#if LWIP_HTTPD_SUPPORT_WEBSOCKET
+static struct websocket_state *
+httpd_find_websocket_state(struct altcp_pcb *pcb);
+
+void
+httpd_websocket_register_callbacks(tWsOpenHandler ws_open_cb,
+                                   tWsCloseHandler ws_close_cb,
+                                   tWsHandler ws_cb)
+{
+  httpd_websocket_open_cb = ws_open_cb;
+  httpd_websocket_close_cb = ws_close_cb;
+  httpd_websocket_cb = ws_cb;
+}
+
+static uint8_t*
+httpd_websocket_prepare_packet(const uint8_t *data, uint16_t *len, uint8_t mode)
+{
+  uint8_t *buf = mem_malloc(*len + 4);
+  if (buf == NULL) {
+    return NULL;
+  }
+
+  int offset = 2;
+  buf[0] = 0x80 | mode;
+  if (*len > 125) {
+    offset = 4;
+    buf[1] = 126;
+    buf[2] = (*len) >> 8;
+    buf[3] = *len;
+  } else {
+    buf[1] = *len;
+  }
+
+  memcpy(&buf[offset], data, *len);
+  *len += offset;
+
+  return buf;
+}
+
+err_t
+httpd_websocket_write(struct altcp_pcb *pcb, const uint8_t *data, uint16_t len, uint8_t mode)
+{
+  uint8_t *buf = httpd_websocket_prepare_packet(data, &len, mode);
+  if (buf == NULL) {
+    LWIP_DEBUGF(HTTPD_DEBUG, ("[ws_write] out of memory\n"));
+    return ERR_MEM;
+  }
+  LWIP_DEBUGF(HTTPD_DEBUG, ("[ws_write] sending packet\n"));
+  err_t retval = http_write(pcb, buf, &len, TCP_WRITE_FLAG_COPY);
+  mem_free(buf);
+
+  return retval;
+}
+
+err_t
+httpd_websocket_broadcast(const uint8_t *data, uint16_t len, uint8_t mode)
+{
+  uint8_t *buf = httpd_websocket_prepare_packet(data, &len, mode);
+  if (buf == NULL) {
+    LWIP_DEBUGF(HTTPD_DEBUG, ("[ws_broadcast] out of memory\n"));
+    return ERR_MEM;
+  }
+
+  struct websocket_state* ws = websocket_connections;
+  while (ws) {
+    LWIP_DEBUGF(HTTPD_DEBUG, ("[ws_broadcast] sending packet\n"));
+    err_t write_ret = http_write(ws->pcb, buf, &len, TCP_WRITE_FLAG_COPY);
+    if (write_ret) {
+      LWIP_DEBUGF(HTTPD_DEBUG, ("[ws_broadcast] error sending packet\n"));
+    }
+    ws = ws->next;
+  }
+  mem_free(buf);
+  return ERR_OK;
+}
+
+/**
+ * Send status code 1000 (normal closure).
+ */
+static err_t
+httpd_websocket_send_close(struct altcp_pcb *pcb)
+{
+  const u8_t buf[] = {0x88, 0x02, 0x03, 0xe8};
+  u16_t len = sizeof (buf);
+  struct websocket_state *ws = httpd_find_websocket_state(pcb);
+
+  if (ws)
+    ws->ws_close = 1;
+
+  LWIP_DEBUGF(HTTPD_DEBUG, ("[ws_sendclose] closing connection\n"));
+  return altcp_write(pcb, buf, len, TCP_WRITE_FLAG_COPY);
+}
+
+static err_t
+httpd_websocket_process_ctrl_frame_part(struct websocket_state *ws, u8_t *data, u32 len)
+{
+  u8_t opcode = ws->ctrl_state.type & 0x0F;
+  err_t ret;
+
+  switch (opcode) {
+    case 0x08: // close
+      LWIP_DEBUGF(HTTPD_DEBUG, ("[ws_parse] close request\n"));
+      if (ws->ws_close) {
+        /*
+         * reply to our close message
+         * return error to force connection closing
+         */
+        return ERR_VAL;
+      }
+
+      httpd_websocket_send_close(ws->pcb);
+      break;
+
+    case 0x09: // ping ?
+      LWIP_DEBUGF(HTTPD_DEBUG, ("[ws_parse] ping!\n"));
+      if (ws->ctrl_state.offset == 0) {
+        u8_t buf[2];
+
+        buf[0] = 0x89; /* pong */
+        buf[1] = ws->ctrl_state.expected_bytes;
+
+        ret = altcp_write(ws->pcb, buf, 2, TCP_WRITE_FLAG_COPY);
+        if (ret != ERR_OK) {
+          LWIP_DEBUGF(HTTPD_DEBUG, ("[ws_parse] sending pong frame header failed!\n"));
+          return ret;
+        }
+      }
+
+      ret = altcp_write(ws->pcb, data, len, TCP_WRITE_FLAG_COPY);
+      if (ret != ERR_OK) {
+        LWIP_DEBUGF(HTTPD_DEBUG, ("[ws_parse] sending pong data failed!\n"));
+        return ret;
+      }
+      break;
+
+    case 0x0A: // pong
+      LWIP_DEBUGF(HTTPD_DEBUG, ("[ws_parse] pong!\n"));
+      /* no any action required */
+      break;
+
+    default:
+      LWIP_DEBUGF(HTTPD_DEBUG, ("[ws_parse] unknown control opcode!\n"));
+      return ERR_VAL;
+  }
+
+  ws->ctrl_state.offset += len;
+  ws->ctrl_state.expected_bytes -= len;
+  if (ws->ctrl_state.expected_bytes == 0) {
+    ws->ctrl_state.offset = 0;
+    /* switching to frame header reading */
+    ws->buf_len = 0;
+  }
+
+  return ERR_OK;
+}
+
+static err_t
+httpd_websocket_process_data_frame_part(struct websocket_state *ws, u8_t *data, u32 len)
+{
+  for(int i = 0; i < len; i++) {
+    data[i] ^= ws->data_state.mask[(ws->data_state.offset + i) % 4];
+  }
+
+  /* user callback */
+  if (httpd_websocket_cb) {
+    err_t err = httpd_websocket_cb(ws->pcb, ws->data_state.type,
+                                   ws->data_state.offset, data, len);
+    if (err != ERR_OK)
+      return err;
+  }
+
+  ws->data_state.offset += len;
+  ws->data_state.expected_bytes -= len;
+  if (ws->data_state.expected_bytes == 0) {
+    if ((ws->data_state.type & 0x80) != 0) {
+      /* all message frames was received */
+      ws->data_state.offset = 0;
+    }
+    /* switching to frame header reading */
+    ws->buf_len = 0;
+  }
+
+  return ERR_OK;
+}
+
+
+/**
+ * Parse websocket frame.
+ *
+ * @return ERR_OK: frame parsed
+ *         ERR_CLSD: close request from client
+ *         ERR_VAL: invalid frame.
+ */
+static err_t
+httpd_websocket_parse(struct altcp_pcb *pcb, struct pbuf *p)
+{
+  u8_t *data = (u8_t *) p->payload;
+  u32 data_len = p->len;
+  int header_len, len, mask_offset, i, ret;
+  struct websocket_state *ws = httpd_find_websocket_state(pcb);
+
+  if (!ws) {
+    LWIP_DEBUGF(HTTPD_DEBUG, ("Error: No saved WS state found\n"));
+    return ERR_VAL;
+  }
+
+  while (data_len > 0) {
+    if (ws->buf_len < sizeof(ws->buf)) {
+      /* get incomplete frame header */
+      if (ws->buf_len == 0) {
+        ws->buf[0] = *data;
+        data++;
+        data_len--;
+        ws->buf_len++;
+      }
+
+      if (data_len == 0) {
+        LWIP_DEBUGF(HTTPD_DEBUG, ("[ws_parse] frame header is incomplete\n"));
+        return ERR_OK;
+      }
+
+      if (ws->buf_len == 1) {
+        ws->buf[1] = *data;
+        data++;
+        data_len--;
+        ws->buf_len++;
+      }
+
+      if ((ws->buf[1] & 0x80) == 0) {
+        LWIP_DEBUGF(HTTPD_DEBUG, ("[ws_parse] frame_header: mask bit must be set for client messages\n"));
+        return ERR_VAL;
+      }
+
+      if (((u32)ws->buf[1] & 0x7f) == 127) {
+        header_len = 14;
+        mask_offset = 10;
+      } else if (((u32)ws->buf[1] & 0x7f) == 126) {
+        header_len = 8;
+        mask_offset = 4;
+      } else {
+        header_len = 6;
+        mask_offset = 2;
+      }
+
+      len = header_len - ws->buf_len;
+      if (len > data_len)
+        len = data_len;
+
+      if (len > 0) {
+        memcpy(ws->buf + ws->buf_len, data, len);
+        data += len;
+        data_len -= len;
+        ws->buf_len += len;
+      }
+
+      if (ws->buf_len < header_len) {
+        LWIP_DEBUGF(HTTPD_DEBUG, ("[ws_parse] frame header is incomplete\n"));
+        return ERR_OK;
+      }
+
+      if (((u32)ws->buf[1] & 0x7f) == 127) {
+        len = (((u32)ws->buf[2]) << 24) | (((u32)ws->buf[3]) << 16) |
+              (((u32)ws->buf[2]) << 8) | ((u32)ws->buf[3]);
+      } else if (((u32)ws->buf[1] & 0x7f) == 126) {
+        len = (((u32)ws->buf[2]) << 8) | ((u32)ws->buf[3]);
+      } else {
+        len = ((u32)ws->buf[1]) & 0x7f;
+      }
+
+      if ((ws->buf[0] & 0x0f) > 7) {
+        /* control frame */
+        if (((u32)ws->buf[0] & 0x80) == 0) {
+          LWIP_DEBUGF(HTTPD_DEBUG, ("[ws_parse] frame_header: control messages must have fin bit set\n"));
+          return ERR_VAL;
+        }
+        if (((u32)ws->buf[1] & 0x7f) >= 126) {
+          LWIP_DEBUGF(HTTPD_DEBUG, ("[ws_parse] frame_header: control messages must be shorter than 126 bytes\n"));
+          return ERR_VAL;
+        }
+        ws->ctrl_state.type = (u32)ws->buf[0];
+        ws->ctrl_state.offset = 0;
+        ws->ctrl_state.expected_bytes = len;
+        for(i = 0; i < 4; i++) ws->ctrl_state.mask[i] = ws->buf[mask_offset + i];
+        if (len == 0)
+          return httpd_websocket_process_ctrl_frame_part(ws, data, len);
+      } else {
+        /* data frame */
+        if ((ws->buf[0] & 0x0f) == 0) {
+          /* continuation frame */
+          if (ws->data_state.offset == 0) {
+            LWIP_DEBUGF(HTTPD_DEBUG, ("[ws_parse] frame_header: continuation frame can't be a first frame\n"));
+            return ERR_VAL;
+          }
+          ws->data_state.type |= ((u32)ws->buf[0] & 0x80);
+        } else {
+          /* text/binary frame */
+          if (ws->data_state.offset != 0) {
+            LWIP_DEBUGF(HTTPD_DEBUG, ("[ws_parse] frame_header: expecting continuation frame\n"));
+            return ERR_VAL;
+          }
+          ws->data_state.type = (u32)ws->buf[0];
+        }
+        ws->data_state.expected_bytes = len;
+        for(i = 0; i < 4; i++) ws->data_state.mask[i] = ws->buf[mask_offset + i];
+        if (len == 0)
+          return httpd_websocket_process_data_frame_part(ws, data, len);
+      }
+
+      /* mark frame_header is ready */
+      ws->buf_len = sizeof(ws->buf);
+    }
+
+    if (data_len == 0)
+      return ERR_OK;
+
+    if (ws->ctrl_state.expected_bytes) {
+      len = ws->ctrl_state.expected_bytes;
+      if (data_len < len)
+        len = data_len;
+
+      ret = httpd_websocket_process_ctrl_frame_part(ws, data, len);
+      if (ret != ERR_OK)
+        return ret;
+
+      data_len -= len;
+      data += len;
+      continue;
+    }
+
+    if (ws->data_state.expected_bytes) {
+      len = ws->data_state.expected_bytes;
+      if (data_len < len)
+        len = data_len;
+
+      ret = httpd_websocket_process_data_frame_part(ws, data, len);
+      if (ret != ERR_OK)
+        return ret;
+
+      data_len -= len;
+      data += len;
+      continue;
+    }
+
+    LWIP_DEBUGF(HTTPD_DEBUG, ("[ws_parse] frame_header: unexpected conditions\n"));
+    return ERR_VAL;
+  }
+
+  return ERR_OK;
+}
+
+static struct websocket_state *
+httpd_find_websocket_state(struct altcp_pcb *pcb)
+{
+  struct websocket_state *p;
+  for (p = websocket_connections; p != NULL; p = p->next) {
+    if (p->pcb == pcb)
+      return p;
+  }
+  return NULL;
+}
+
+static void
+httpd_websocket_add_connection(struct websocket_state *ws)
+{
+  /* add the connection to the list */
+  ws->next = websocket_connections;
+  websocket_connections = ws;
+}
+
+static void
+httpd_websocket_remove_connection(struct websocket_state *ws)
+{
+  /* take the connection off the list */
+  if (websocket_connections) {
+    if (websocket_connections == ws) {
+      websocket_connections = ws->next;
+    } else {
+      struct websocket_state *last;
+      for (last = websocket_connections; last->next != NULL; last = last->next) {
+        if (last->next == ws) {
+          last->next = ws->next;
+          break;
+        }
+      }
+    }
+  }
+}
+#endif /* LWIP_HTTPD_SUPPORT_WEBSOCKET */
+
 /**
  * Data has been received on this pcb.
  * For HTTP 1.0, this should normally only happen once (if the request fits in one packet).
@@ -2557,6 +3134,29 @@ http_recv(void *arg, struct altcp_pcb *pcb, struct pbuf *p, err_t err)
   LWIP_DEBUGF(HTTPD_DEBUG | LWIP_DBG_TRACE, ("http_recv: pcb=%p pbuf=%p err=%s\n", (void *)pcb,
               (void *)p, lwip_strerr(err)));
 
+  #if LWIP_HTTPD_SUPPORT_WEBSOCKET
+    if (hs != NULL && hs->is_websocket) {
+      if (p == NULL) {
+        LWIP_DEBUGF(HTTPD_DEBUG, ("http_recv: buffer error\n"));
+        http_close_or_abort_conn(pcb, hs, 0);
+        return ERR_BUF;
+      }
+      altcp_recved(pcb, p->tot_len);
+      err_t err = httpd_websocket_parse(pcb, p);
+      if (p != NULL) {
+        /* otherwise tcp buffer hogs */
+        LWIP_DEBUGF(HTTPD_DEBUG, ("[ws] freeing buffer\n"));
+        pbuf_free(p);
+      }
+      if (err == ERR_CLSD) {
+        http_close_conn(pcb, hs);
+      }
+      /* reset timeout */
+      hs->retries = 0;
+      return ERR_OK;
+    }
+  #endif /* LWIP_HTTPD_SUPPORT_WEBSOCKET */
+
   if ((err != ERR_OK) || (p == NULL) || (hs == NULL)) {
     /* error or closed by other side? */
     if (p != NULL) {
@@ -2629,6 +3229,9 @@ http_recv(void *arg, struct altcp_pcb *pcb, struct pbuf *p, err_t err)
       pbuf_free(p);
     }
   }
+
+  /* reset timeout */
+  hs->retries = 0;
   return ERR_OK;
 }
 
diff --git a/lib/lwip/lwip/src/core/def.c b/lib/lwip/lwip/src/core/def.c
index 11ad31b6f70..c151db56acc 100644
--- a/lib/lwip/lwip/src/core/def.c
+++ b/lib/lwip/lwip/src/core/def.c
@@ -132,8 +132,11 @@ lwip_strnistr(const char *buffer, const char *token, size_t n)
   if (tokenlen == 0) {
     return LWIP_CONST_CAST(char *, buffer);
   }
+  char token_upc = *token | 0x20;
+  if (token_upc < 'a' || token_upc > 'z') token_upc = '\0';
   for (p = buffer; *p && (p + tokenlen <= buffer + n); p++) {
-    if (lwip_strnicmp(p, token, tokenlen) == 0) {
+    if ((*p == *token || (token_upc && (*p | 0x20) == token_upc)) &&
+        (lwip_strnicmp(p, token, tokenlen) == 0)) {
       return LWIP_CONST_CAST(char *, p);
     }
   }
@@ -181,12 +184,21 @@ lwip_stricmp(const char *str1, const char *str2)
  * @ingroup sys_nonstandard
  * lwIP default implementation for strnicmp() non-standard function.
  * This can be \#defined to strnicmp() depending on your platform port.
+ * FIXED version with len=0:
+ * --len happens first: len=-1 (wraps to SIZE_MAX)
+ * check (SIZE_MAX != 0) → would continue, but...
+ * Actually, with --len at the end of do-while, it decrements BEFORE the check
+ * So the condition is evaluated with the NEW value
  */
 int
 lwip_strnicmp(const char *str1, const char *str2, size_t len)
 {
   char c1, c2;
 
+  if (len == 0) {
+    return 0;  // Explicit check prevents underflow
+  }
+
   do {
     c1 = *str1++;
     c2 = *str2++;
@@ -206,7 +218,7 @@ lwip_strnicmp(const char *str1, const char *str2, size_t len)
         return 1;
       }
     }
-    len--;
+    --len; // CORRECT: Decrements BEFORE the check
   } while ((len != 0) && (c1 != 0));
   return 0;
 }
diff --git a/lib/lwip/lwip/src/include/lwip/apps/httpd.h b/lib/lwip/lwip/src/include/lwip/apps/httpd.h
index dc91dec369b..cbbbb056209 100644
--- a/lib/lwip/lwip/src/include/lwip/apps/httpd.h
+++ b/lib/lwip/lwip/src/include/lwip/apps/httpd.h
@@ -242,6 +242,55 @@ void httpd_post_data_recved(void *connection, u16_t recved_len);
 
 #endif /* LWIP_HTTPD_SUPPORT_POST */
 
+#if LWIP_HTTPD_SUPPORT_WEBSOCKET
+
+#include "lwip/altcp.h" // must use for websockets
+
+typedef enum {
+  WS_TEXT_MODE = 0x01,
+  WS_BIN_MODE  = 0x02,
+} WS_MODE;
+
+typedef err_t (*tWsHandler)(struct altcp_pcb *pcb, uint8_t mode, uint32_t offset,
+                            uint8_t *data, uint32_t data_len);
+typedef void (*tWsOpenHandler)(struct altcp_pcb *pcb, const char *uri);
+typedef void (*tWsCloseHandler)(struct altcp_pcb *pcb);
+
+/**
+ * Write data into a websocket.
+ *
+ * @param pcb tcp_pcb to send.
+ * @param data data to send.
+ * @param len data length.
+ * @param mode WS_TEXT_MODE or WS_BIN_MODE.
+ * @return ERR_OK if write succeeded.
+ */
+err_t httpd_websocket_write(struct altcp_pcb *pcb, const uint8_t *data,
+                            uint16_t len, uint8_t mode);
+
+/**
+ * Broadcast a message to all connected WebSocket clients.
+ *
+ * @param data data to send.
+ * @param len data length.
+ * @param mode WS_TEXT_MODE or WS_BIN_MODE.
+ * @return ERR_OK if write succeeded.
+ */
+err_t httpd_websocket_broadcast(const uint8_t *data, uint16_t len,
+                                uint8_t mode);
+
+/**
+ * Register websocket callback functions. Use NULL if callback is not needed.
+ *
+ * @param ws_open_cb called when new websocket is opened.
+ * @param ws_close_cb called when websocket is closed.
+ * @param ws_cb called when data is received from client.
+ */
+void httpd_websocket_register_callbacks(tWsOpenHandler ws_open_cb,
+                                        tWsCloseHandler ws_close_cb,
+                                        tWsHandler ws_cb);
+#endif /* LWIP_HTTPD_SUPPORT_WEBSOCKET */
+
 void httpd_init(void);
 
 #if HTTPD_ENABLE_HTTPS
diff --git a/lib/lwip/lwip/src/include/lwip/apps/httpd_opts.h b/lib/lwip/lwip/src/include/lwip/apps/httpd_opts.h
index 6bc06017246..2b4234d999b 100644
--- a/lib/lwip/lwip/src/include/lwip/apps/httpd_opts.h
+++ b/lib/lwip/lwip/src/include/lwip/apps/httpd_opts.h
@@ -136,6 +136,11 @@
 #define LWIP_HTTPD_SUPPORT_POST   0
 #endif
 
+/** Set this to 1 to support Websockets */
+#if !defined LWIP_HTTPD_SUPPORT_WEBSOCKET || defined __DOXYGEN__
+#define LWIP_HTTPD_SUPPORT_WEBSOCKET 0
+#endif
+
 /* The maximum number of parameters that the CGI handler can be sent. */
 #if !defined LWIP_HTTPD_MAX_CGI_PARAMETERS || defined __DOXYGEN__
 #define LWIP_HTTPD_MAX_CGI_PARAMETERS 16
@@ -188,7 +193,8 @@
 /** Set this to 1 to use a memp pool for allocating
  * struct http_state instead of the heap.
  * If enabled, you'll need to define MEMP_NUM_PARALLEL_HTTPD_CONNS
- * (and MEMP_NUM_PARALLEL_HTTPD_SSI_CONNS for SSI) to set the size of
+ * (and MEMP_NUM_PARALLEL_HTTPD_SSI_CONNS for SSI,
+ * MEMP_NUM_PARALLEL_HTTPD_WEBSOCKET_CONNS for WebSockets) to set the size of
  * the pool(s).
  */
 #if !defined HTTPD_USE_MEM_POOL || defined __DOXYGEN__
diff --git a/lib/lwip/u-boot/lwipopts.h b/lib/lwip/u-boot/lwipopts.h
index 00a6f1f340f..671982c1af9 100644
--- a/lib/lwip/u-boot/lwipopts.h
+++ b/lib/lwip/u-boot/lwipopts.h
@@ -251,6 +251,9 @@
 #if defined(CONFIG_LWIP_HTTPD_DYNAMIC_HEADERS)
 #define LWIP_HTTPD_DYNAMIC_HEADERS      1
 #endif
+#if defined(CONFIG_LWIP_HTTPD_SUPPORT_WEBSOCKET)
+#define LWIP_HTTPD_SUPPORT_WEBSOCKET    1
+#endif
 #endif
 
 #define LWIP_LISTEN_BACKLOG             0
diff --git a/net/lwip/Kconfig b/net/lwip/Kconfig
index 146dab3cd86..7bf3cd3aa40 100644
--- a/net/lwip/Kconfig
+++ b/net/lwip/Kconfig
@@ -104,4 +104,8 @@ config LWIP_HTTPD_DYNAMIC_HEADERS
 	bool
 	depends on LWIP_HTTPD
 
+config LWIP_HTTPD_SUPPORT_WEBSOCKET
+	bool
+	depends on LWIP_HTTPD
+
 endif # NET_LWIP
-- 
2.53.0

