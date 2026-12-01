Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 920AC606A320
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 09:12:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=MRvGJk07;
	dkim=pass (2048-bit key, unprotected) header.d=phytec.de header.i=@phytec.de header.a=rsa-sha256 header.s=selector2 header.b=F7MFSkJQ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id BA69F6082D;
	Tue,  1 Dec 2026 09:12:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id J6L12mQZjEQP; Tue,  1 Dec 2026 09:12:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DFEB36087F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796116361;
	b=VMK4k/uXr49opOXTD7iPQdBYMkoTOvuaY2KQv4KRkOF+CE2pXpzAUfTjNJs4TK2UzSBn
	 AmWhURMCoLwM0g2B7z3M7Znutu6PT+9p3bjLe0cHu97mniby6GxFY+Sdbs1KnUpCCqk7L
	 bk7O6MIUxYPoiPQ9sj8/qlTO1N4GLUfuNSQve+KAc7rMyf+5B/vJMC+voreqMHaFmTOfx
	 cEtDMP2gug7+InzRoNsHZokvBs6r4u1uVOAjqqnMuId77zCsd2VSCwk9qhBc2ZRVymeLq
	 0UjskjgCL7Uux5sjKIMA70dRHv7BkBPhHkvgNSr2ypkmHb9LYS8hZ2Hmwrz0oAg5z5g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796116361;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ld-processed:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=opbHn6Om0hLLHKvhHA+3NbSuKGPSHpnHnlwP31fZqCk=;
	b=B7MpN520jtS/2nBobLhV4AiZQxavXh7UNZpSmPOohE6shfyZDl7cBMJPBDrEpYmDnjsw
	 s720Pzr2llPda9kO+U+AM+Yz0pvjf1AG/HWy1bTi6ETTL0eHSb+YdCDCrSZqlF0gjWn33
	 n7/qUVsdJNo9yQ/+YRsfLf/+SDnKmXzg6xDxb6XBHpDCTowPE9tiI1SlKYRxADlXD/1QQ
	 KM0GiW/0y0ln5hOo9W7WqeYnWCTuhoP6TBJ2in7Fr6j46+0/1gbRYI+YookMv0leQ1jzK
	 vg17aq/5lG0EB5yUhKZf+V9WmnFLqNh39yZZZj7LqRH02pIho9smaTjE97XPgfcAq1Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796116361;
	bh=opbHn6Om0hLLHKvhHA+3NbSuKGPSHpnHnlwP31fZqCk=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=MRvGJk07U3dwZ4XIlPAADJpL+V0nVWHWFEyF6/jcZaL+CDGMVpWuZq8WBlv8BL/AE
	 MRQTvBcDrwX88I2HlTHGAe7CJx/wn9xEbw9bgdXGuMlEaCboiHeM+MyToKrIO8CcwM
	 lfUvO20rfTkcwQNR1aqfhQNVKm10C7kRqjjXybRjZkWFKNpq6DdRdmHk8RUzkuE+uA
	 RHCA2EI4V4FPAqLwvKi8sGMn81Lt7ozPILUSjjH/uxRh424+qttIvP5JOi3pHGuRnf
	 edqAl6XhUMAkpFJKqey2tiPsOLUVVQmuv0erJnTdq47Qft3TPhZ3XW83Io/NZLqTgM
	 PHVZVznGYJS4w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DFEB36087F;
	Tue,  1 Dec 2026 09:12:40 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id DF10A2BD
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 09:12:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C513B81013
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 09:12:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id e6_1W5mG7K8d for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 09:12:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 721BA81011
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::1;
 helo=am0pr83cu005.outbound.protection.outlook.com;
 envelope-from=l.anderweit@phytec.de; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=phytec.de
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=phytec.de header.i=@phytec.de header.a=rsa-sha256
 header.s=selector2 header.b=F7MFSkJQ
Received: from AM0PR83CU005.outbound.protection.outlook.com
 (mail-westeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::1])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 721BA81011
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 09:12:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=phytec.de; s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=opbHn6Om0hLLHKvhHA+3NbSuKGPSHpnHnlwP31fZqCk=;
 b=F7MFSkJQChfDzOEpIU9dn2hNsNYdTNbPT5qGLyDgeai+M8okiEHjptiOvideE6Nj0YcnyKFtrNQca5GJXnePv6uFUuY2ze7BRiygeKY6BQAiWJyeVxpJJkqx2OAsfc/I8la8xXinMVP0H8kddSUNmKK27R0f6s8j5uQOMBesFvzR+Z2MFfNd42lguuw+0ywadj2coP3/6xty6IUWYHtd12x3VpcUWsR9BSTZoBPbTTbwtBlr2aEfHuZ6GVHezY/YC+Gcp09Wy8ZaCfciuodKLr/TmdONgLc5qQPa+Ryg9lUOGo+ae0GYHSvskCzmPMkdkg8WUxTKRiY4E+aWCBrKKg==
Received: from DB8P195MB0536.EURP195.PROD.OUTLOOK.COM (2603:10a6:10:15f::21)
 by BESP195MB976625.EURP195.PROD.OUTLOOK.COM (2603:10a6:b10:10a::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 09:12:31 +0000
Received: from DB8P195MB0536.EURP195.PROD.OUTLOOK.COM
 ([fe80::4d7a:eec5:7465:2f90]) by DB8P195MB0536.EURP195.PROD.OUTLOOK.COM
 ([fe80::4d7a:eec5:7465:2f90%6]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 09:12:31 +0000
From: Leonard Anderweit <l.anderweit@phytec.de>
To: "sbabic@nabladev.com" <sbabic@nabladev.com>, "festevam@gmail.com"
 <festevam@gmail.com>, Primoz Fiser <primoz.fiser@norik.com>,
 "uboot-imx@nxp.com" <uboot-imx@nxp.com>, "trini@konsulko.com"
 <trini@konsulko.com>, Teresa Remmet <t.remmet@phytec.de>
CC: "upstream@lists.phytec.de" <upstream@lists.phytec.de>,
 "u-boot@lists.u-boot-project.org" <u-boot@lists.u-boot-project.org>
Subject: Re: [Upstream] [PATCH] board: phytec: phycore-imx8mm: Enable CAAM in
 SPL
Thread-Topic: [Upstream] [PATCH] board: phytec: phycore-imx8mm: Enable CAAM in
 SPL
Thread-Index: AQHdgXEp6FwD8VpoSE+kkdqfOzgoZrdH5UwA
Date: Tue, 1 Dec 2026 09:12:31 +0000
Message-ID: <766a0902d3fa7df9d701800308be505d79b7c353.camel@phytec.de>
References: <20261201085058.3897979-1-primoz.fiser@norik.com>
In-Reply-To: <20261201085058.3897979-1-primoz.fiser@norik.com>
Accept-Language: de-DE, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=phytec.de;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DB8P195MB0536:EE_|BESP195MB976625:EE_
x-ms-office365-filtering-correlation-id: 67fab1e6-15e4-4139-b6cf-08df4f8b3aaf
x-ld-processed: e609157c-80e2-446d-9be3-9c99c2399d29,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|18002099003|22082099003|56012099006|10067099003|11063799006|261022075727099003|261021121427099003|261102123227099003|261009221227099003|261009223027099003|38070700021;
x-microsoft-antispam-message-info: oCqei0hZm0/hamfadMjHguRzpnK4vEY7tuezsss6gi51IbYji3HqRZNrhRdD/zy83eV9JwBJUO1dX0rdDtMh0m4NiOupo35JTMepd/5JqpAzODLMIZlwlsbM0Cdatc0uP9MHVEbyaSqZD9G+pMuMQf8INFLrqZu4jcKmze7L4YJg+Q7b8nakp4AgXC+4z5AxilsI3SajB8gKbclX2xXi6ly8Wamu4cnE1FObq932TUKRWrAMcnZ1kr3yLs8g47r3TaNBqeZEoTGJxSEWNxmvOx9lopflQ2xrMLu6CoEfs1DZRmUeg/FgNEvy6ZurFZTGZm1TlY9Qx0YUI2AqwSdyH0uZF0cIbhvM4b1boqzCvNmxDxhZG6xjLr4dE6onZaioNg8htr1A40rOPLNGwbishM6oyYjdDoatY0MyI/OyUq1vIWNZd/uFE0WKPPwFg7VovVS2dYwoI1gXle0+DjDsz7iAvQTIUSiCaPUybAdOcaW/L721+s61Jbte38QvujorpB/wu3xlO7mqh4hK1GN07LS4SXPmApY7Nq/mvl4r3ODkkw2icx9Im9CF0QtgYvIxGlj+OIHR+tB6JPz1wruFFkgkvvzjE1o8qcb91APmkhQ5pQR5KQtE+g22vTabq3/a/Kz2107BoTQtNR2Y4jHnrU75khGyjLV94doi5RdyvRWRKsQHH8WYvPbN5bMkUN9qHsvbKznnV/Y1Xl17grYUZpvbDM5t7ww1B0BDuezeHps=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DB8P195MB0536.EURP195.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(18002099003)(22082099003)(56012099006)(10067099003)(11063799006)(261022075727099003)(261021121427099003)(261102123227099003)(261009221227099003)(261009223027099003)(38070700021);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?Y0dqYTZEc1lyVkhoM25IUTFFbkFPdVBFWVJISlpnU1FNM3VYTHVDa3BjczFF?=
 =?utf-8?B?Y3NjR0huK0NqY3U1NlhkeVJ5ZmRWKy8xTmU5ejFjbElxbmQ4SWxqS3daUzNE?=
 =?utf-8?B?VU5MN0NhNWR6SldEUnNJZkZ0anhyTjhiWkZ3cGdqdFJQc1dmWTR0OGdPM0Q5?=
 =?utf-8?B?WWlQbG1NVlA0S1RQaEFsM3JoYlpMblFPeU1URlNxOHlnbUhvbndiN2RyVUxR?=
 =?utf-8?B?ZVdYU2JmbUpyRzFVV2IrK05FYnhHVFBzRjRweWJ2TkJ2bTVoZUtUc2tyNU91?=
 =?utf-8?B?TFY5YUxBV0F0ZXF2ZkdDTytDS0I5dXZzWUNqL3poU0lHVFB0TlFUQkZ6eGhr?=
 =?utf-8?B?MmplOGVVckRSb0tMUWhxYUVRQXFabi9IZE9uR3BZN2Ftb2pybnB0Q09pRmMw?=
 =?utf-8?B?dEsyR2hoRGxnRjB6aklUUHE1UURFcTFuYml4NFo1QTdyMVJuRUMvcUx2TFRV?=
 =?utf-8?B?YkFxZTJFWnRGRnVuTytnMHhBL0U0d2ptbnVqc2pMMUdjazg3d1JzR3NXN3pQ?=
 =?utf-8?B?UGFPTUNXYityOVcwM3NvU2lLYTZNb1hOZ0RZQVpvT3FOcHVteDVkVVRzK1JQ?=
 =?utf-8?B?WFBFOUpjVVh6c2ZJVVBUSlFEclUxQjJjTDlmWXJxS0ErV2N3WUs0MGs5UmFC?=
 =?utf-8?B?ZTEzd1ZEaHRMZVZMVE9mQzJhS09qUzR0NytxbWhFbGFreU1naU44ekVVWmEv?=
 =?utf-8?B?NFRMNXduU3NHYngrQzV4cFpkUTZwdnZiUGVtanZ2YUpJQncxS3NQVmdSb3NL?=
 =?utf-8?B?d2JqZm5KZ0xWb1JURG1hLzJhSWE0TGw4SXB2RCtXa0FuNXJzNWxld2cwcURP?=
 =?utf-8?B?cnhkWXVIbDlHWklhOTNyNnJUbVlBdHFUaHNoL3RsK0k3T3VaVjFTcWpRM1ZR?=
 =?utf-8?B?NExCTW9KTHdtcHVoWXp5T0ptSm4ybENoWkdCZUNXbGdNR1RJb0JUUGVraVo4?=
 =?utf-8?B?alNMUHZZM0o5RWthNmNTY3ZmdVZWY1hKdFQrUWtELzZSNkUrZTFwQ3NpeG9V?=
 =?utf-8?B?OXVvMGZITWZJaG1hSnhyVkNIRURWWXh5MDJZOUhQTHZ4WWkyVFpBNU43bGR6?=
 =?utf-8?B?ZG8zZ1htWXd2V2xpRXlVOUluRng1amYxTWoySm0zR3Q4cjluSHFQTURra0FF?=
 =?utf-8?B?dVk3bmp4L3Z4U2ZJbzZtWFNCbVBpcWgwaVhJbWZFeVU2WDBFMDA1L3d6Tkpp?=
 =?utf-8?B?Q3BVQWFmaEYwR3ZiVXN6QS9qdFRwNEdoTmF6TWh0V212ZWlCNTU2NXhTSm1Z?=
 =?utf-8?B?UFlaeElMLytnRVMxN05wVWMwVUhkWUZhVUlOQlZ0MXBwZnhhbUI1ZGtDUlBE?=
 =?utf-8?B?d3NTNzl1aXh5UlpQcVh3cXI4TTUvSkYwWjB0TU40cTlpdXJ3Uk1VSEdvd0Qx?=
 =?utf-8?B?SnR2aHM2dy9IY3JUWEgvdmo4eExiRVUwZWlSMFl5VndqeVJjWHdHemIyWmRt?=
 =?utf-8?B?SitGQ2RNTU5MS1hEbFJOVmcwQ0U5UVp2WDlBU0dPQ1NQTTFyNGNNWkFOS2tv?=
 =?utf-8?B?Q0xKcU9JODM3MDFaend4elNiMXN3OVUwNC9LN0UyZldOWXd6ZWNUN1htR0xx?=
 =?utf-8?B?RGxlZG9jYlNVNnQ0aGREbk5YaUFqTDJOZzNQeHNYQVdzV1pQSlF5b21HQW9J?=
 =?utf-8?B?U1FBSit1K3dOY29hZHZ2OEFzNXRCWnVaRC9NQjJpd25jUG5nUVJ2bldoaE1G?=
 =?utf-8?B?SnE5T3VtQi9CTnJBNnQxa2NZTFRWWGtJa3FJT3Q1MGVOMHdmdU8rdDk0S001?=
 =?utf-8?B?VGFoTlFnQ052cmhsd0dFY1Z4NUttZTZiSXA5aTQ4R0tIRFc3SnE5WGVmVGli?=
 =?utf-8?B?UWdLelE1Rk5ZTE1NQ0lGZVprOS9iczhjaHdxbURLczJqUGVGOTExUEkzWVFJ?=
 =?utf-8?B?WEczY1YwQklNeWQ2WVMrNmhnL2ZIdVRQWmtSL3dKZGtCQ1Z2TG45Z1EzeUFC?=
 =?utf-8?B?d21nRFFGaW5RdzViRy85anZwZWtsL1VqbndrdnRRcll6TlBuV3c0STdZQnIr?=
 =?utf-8?B?cllCRGpzUk5XN3hacmk1aXdLODJabkJiaUc3WVlSanlWYnExRkFDdHozNTlR?=
 =?utf-8?B?VkFCeFJoeXB5UnhvaG9GZ3BYSmtsc28xV3RNQkgycTY5S1ZOMzliQ0Nwdlhy?=
 =?utf-8?B?T3Fra2wyS3JKdXo2dGZ3d1ViVTU3dER5MkRndjFZTU40bFRST21YRTJCUmJT?=
 =?utf-8?B?T09UN2swWVNmSDVhazRUT25OWUJzWW4xZGl4Q21HZ2tPZXdnTFRvR2VNQjlU?=
 =?utf-8?B?TDNqRmZiTkh1OFN1dUV6TXoycHJBd1hJMlh5M0tkRmpzcy9MTDFwd0VNeEg2?=
 =?utf-8?B?bkxKM1c4VlIxWUVrQlBsRnArUFkvL3g0TjJBMUFQNlVvNFlXS0R6UT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <A6A5D7D86E277F43BAAFB0DD2196E3E0@EURP195.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: phytec.de
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DB8P195MB0536.EURP195.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 67fab1e6-15e4-4139-b6cf-08df4f8b3aaf
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 09:12:31.2935 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: e609157c-80e2-446d-9be3-9c99c2399d29
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: /kDOk3Rhc0M6oVgCKKWgDF/zGIDL+SrGoinvBQk4QD8ybAxmTdttaJW1R60OHa5SPolJGIxYQAuptlLjb9YilA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BESP195MB976625
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QW0gRGllbnN0YWcsIGRlbSAwMS4xMi4yMDI2IHVtIDA5OjUwICswMTAwIHNjaHJpZWIgUHJpbW96
IEZpc2VyOg0KPiBBZGQgc3BsX2JvYXJkX2luaXQoKSBhbmQgY2FsbCBhcmNoX21pc2NfaW5pdCgp
IHRvIHByZXBhcmUgQ0FBTSBpbiBTUEwNCj4gb24NCj4gYm90aCBwaHlDT1JFLWkuTVg4TU0gU29N
IGJhc2VkIGJvYXJkcy4NCj4gDQo+IENBQU0gbXVzdCBiZSBpbml0aWFsaXplZCBpbiBTUEwgZm9y
IEhBQiBzZWN1cmUgYm9vdC4gT24gaS5NWDhNLCB0aGUNCj4gQ0FBTQ0KPiBkcml2ZXIgYXNzaWdu
cyBqb2IgcmluZyAwIHRvIHRoZSBzZWN1cmUgd29ybGQgYW5kIGluc3RhbnRpYXRlcyB0aGUNCj4g
Uk5HDQo+IHdoZW4gcnVubmluZyBpbiBTUEwsIGJlZm9yZSB0aGUgbmV4dCBib290IHN0YWdlIGlz
IGF1dGhlbnRpY2F0ZWQgYnkNCj4gSEFCLA0KPiB3aGljaCB1c2VzIENBQU0gdGhyb3VnaCB0aGUg
Qm9vdFJPTS4NCj4gDQo+IFRoaXMgYWxpZ25zIHBoeUNPUkUtaS5NWDhNTSB3aXRoIG90aGVyIGku
TVg4TSBib2FyZHMsIHdoaWNoIGFscmVhZHkNCj4gcHJvYmUgQ0FBTSBmcm9tIHNwbF9ib2FyZF9p
bml0KCkuDQo+IA0KPiBTaWduZWQtb2ZmLWJ5OiBQcmltb3ogRmlzZXIgPHByaW1vei5maXNlckBu
b3Jpay5jb20+DQpSZXZpZXdlZC1ieTogTGVvbmFyZCBBbmRlcndlaXQgPGwuYW5kZXJ3ZWl0QHBo
eXRlYy5kZT4NCg0KPiAtLS0NCj4gwqBib2FyZC9waHl0ZWMvcGh5Y29yZV9pbXg4bW0vc3BsLmPC
oMKgwqDCoMKgwqDCoCB8IDUgKysrKysNCj4gwqBjb25maWdzL2lteDhtbS1waHlnYXRlLXRhdXJp
LWxfZGVmY29uZmlnIHwgMSArDQo+IMKgY29uZmlncy9waHljb3JlLWlteDhtbV9kZWZjb25maWfC
oMKgwqDCoMKgwqDCoMKgIHwgMSArDQo+IMKgMyBmaWxlcyBjaGFuZ2VkLCA3IGluc2VydGlvbnMo
KykNCj4gDQo+IGRpZmYgLS1naXQgYS9ib2FyZC9waHl0ZWMvcGh5Y29yZV9pbXg4bW0vc3BsLmMN
Cj4gYi9ib2FyZC9waHl0ZWMvcGh5Y29yZV9pbXg4bW0vc3BsLmMNCj4gaW5kZXggYTM4Nzk4ODFl
YjdkLi5hODY4NjFiYWE4YzAgMTAwNjQ0DQo+IC0tLSBhL2JvYXJkL3BoeXRlYy9waHljb3JlX2lt
eDhtbS9zcGwuYw0KPiArKysgYi9ib2FyZC9waHl0ZWMvcGh5Y29yZV9pbXg4bW0vc3BsLmMNCj4g
QEAgLTExNSw2ICsxMTUsMTEgQEAgaW50IGJvYXJkX2ZpdF9jb25maWdfbmFtZV9tYXRjaChjb25z
dCBjaGFyDQo+ICpuYW1lKQ0KPiDCoAlyZXR1cm4gMDsNCj4gwqB9DQo+IMKgDQo+ICt2b2lkIHNw
bF9ib2FyZF9pbml0KHZvaWQpDQo+ICt7DQo+ICsJYXJjaF9taXNjX2luaXQoKTsNCj4gK30NCj4g
Kw0KPiDCoHZvaWQgYm9hcmRfaW5pdF9mKHVsb25nIGR1bW15KQ0KPiDCoHsNCj4gwqAJaW50IHJl
dDsNCj4gZGlmZiAtLWdpdCBhL2NvbmZpZ3MvaW14OG1tLXBoeWdhdGUtdGF1cmktbF9kZWZjb25m
aWcNCj4gYi9jb25maWdzL2lteDhtbS1waHlnYXRlLXRhdXJpLWxfZGVmY29uZmlnDQo+IGluZGV4
IDc3NzEyMzU1ZmJhYy4uODM2MjllODg5N2E3IDEwMDY0NA0KPiAtLS0gYS9jb25maWdzL2lteDht
bS1waHlnYXRlLXRhdXJpLWxfZGVmY29uZmlnDQo+ICsrKyBiL2NvbmZpZ3MvaW14OG1tLXBoeWdh
dGUtdGF1cmktbF9kZWZjb25maWcNCj4gQEAgLTM0LDYgKzM0LDcgQEAgQ09ORklHX0RFRkFVTFRf
RkRUX0ZJTEU9ImlteDhtbS1waHlnYXRlLXRhdXJpLWwiDQo+IMKgQ09ORklHX1NZU19DQlNJWkU9
MjA0OA0KPiDCoENPTkZJR19TWVNfUEJTSVpFPTIwNzQNCj4gwqBDT05GSUdfQk9BUkRfTEFURV9J
TklUPXkNCj4gK0NPTkZJR19TUExfQk9BUkRfSU5JVD15DQo+IMKgQ09ORklHX1NQTF9TWVNfTUFM
TE9DPXkNCj4gwqBDT05GSUdfU1BMX0hBU19DVVNUT01fTUFMTE9DX1NUQVJUPXkNCj4gwqBDT05G
SUdfU1BMX0NVU1RPTV9TWVNfTUFMTE9DX0FERFI9MHg0MjIwMDAwMA0KPiBkaWZmIC0tZ2l0IGEv
Y29uZmlncy9waHljb3JlLWlteDhtbV9kZWZjb25maWcgYi9jb25maWdzL3BoeWNvcmUtDQo+IGlt
eDhtbV9kZWZjb25maWcNCj4gaW5kZXggYTdlNWJlYzBlYzkzLi40MTk3MTljMzI2YjcgMTAwNjQ0
DQo+IC0tLSBhL2NvbmZpZ3MvcGh5Y29yZS1pbXg4bW1fZGVmY29uZmlnDQo+ICsrKyBiL2NvbmZp
Z3MvcGh5Y29yZS1pbXg4bW1fZGVmY29uZmlnDQo+IEBAIC00MCw2ICs0MCw3IEBAIENPTkZJR19E
RUZBVUxUX0ZEVF9GSUxFPSJpbXg4bW0tcGh5Ym9hcmQtcG9saXMtcmRrIg0KPiDCoENPTkZJR19T
WVNfQ0JTSVpFPTIwNDgNCj4gwqBDT05GSUdfU1lTX1BCU0laRT0yMDc0DQo+IMKgQ09ORklHX0JP
QVJEX0xBVEVfSU5JVD15DQo+ICtDT05GSUdfU1BMX0JPQVJEX0lOSVQ9eQ0KPiDCoENPTkZJR19T
UExfU1lTX01BTExPQz15DQo+IMKgQ09ORklHX1NQTF9IQVNfQ1VTVE9NX01BTExPQ19TVEFSVD15
DQo+IMKgQ09ORklHX1NQTF9DVVNUT01fU1lTX01BTExPQ19BRERSPTB4NDIyMDAwMDANCg0K
