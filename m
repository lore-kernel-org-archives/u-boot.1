Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0807606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 02:07:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=vYwQAh56
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BDD48809BF;
	Wed, 23 Dec 2026 02:07:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Wnfb0jdK1Nta; Wed, 23 Dec 2026 02:07:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C1D5A809CE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797991642;
	b=ZRwBVUshcrm4wzDlyNN0lyGUv/QPrCuFZThRYkR7jwHMPGbUs/M+kIps/wLOVrIipqvq
	 4gBcqzjLbZwN0TCKm2yQHVqisN2JvXhiMYe0uiPjMMgozAYTn44XfBdVI6VB2Rwcj7/nk
	 91P9e8OVaCxzjEtHwRAlqXGtfSRkOEr/1tQdP1PsVGkHo2IwhsuOdSl4gYvEiufFkMr0b
	 Fs8+LO3uUbwua2y3cNA6p6QCkWAECpUpyJCSsSAILkJt2T5rw23WvC478qpoxuQLilBfu
	 7If+pxkNkcAmGMeJYLAx3uMvt75Ri/+lFL8yPmKuA7RCqUHp9kxdtD1i9PTSoZQUACQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797991642;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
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
	bh=9QO1OuYn86uH98m6+Q/rZq1Vzlq6/VHL432dX8SNcHQ=;
	b=bxphtvnXUx3mfpNsgNfHSVG23Wosmbc9Lf7skGn4oKoQTPwd8xSQZm1HaBhGm+8QtMPO
	 Am2ydHjJPnDQGBcljkMe65FIuH3vm0pnXNQr+oAm6mUFKBRnLFw44d9HzqlQpF8wkhyrx
	 zU5+6OpqYdzYXWM5fY2fC9UtQYvFE8vIHkkYhv40vh1BeBTvDnP9+Qj4s6XP7vJiI351L
	 JLR+KmoY4H3yTs9e4dIoVvxkAA1E8xRzhc+/R/NeTWH97WwoM0wzeCkeq28df3HS8ynrM
	 PJQ2/R3ADmHSW5Mbgb8UGZXguQvzlxN88rGAnL+qIK+LA00O798O8Hh1MtxAniGF0tA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797991642;
	bh=9QO1OuYn86uH98m6+Q/rZq1Vzlq6/VHL432dX8SNcHQ=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=vYwQAh566HhuXHW/p4gilTJaT2VPpS8HhP0q1Vjoz/nDqqwYUeaxXZK4GDgpvZ18v
	 g4+zjriSS9domDVA/+lc3nxSnKEs+vowlgf20qcdEIy1MWQXIF/t2o5WqxmwXXRs3j
	 q+bx8I/nx6NIT7xS1OVXg4TSkE3ZmGU4UDgoDvBsA6MuBn3tvHWEwHXRmNaq0aK2iS
	 KO24G5IpFgEU9IM/rSi4twiQf/MsllEjavIval3C/MctHBialTkxE+HIb3ISbkswUm
	 8cr4jS66BaeFHNIsWLh8smJDI3e3DpDe/bnXR21gDIG2/0w9LatfKMzSE+M9bCuE3n
	 Ij9tp395VdMag==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C1D5A809CE;
	Wed, 23 Dec 2026 02:07:22 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 794973F0
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 02:07:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 60E95606FD
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 02:07:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QvZ9QzP-fasW for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 02:07:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1D750605E5
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2406:e500:4440:2::70c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2406:e500:4440:2::70c;
 helo=chn02-bjs-obe.outbound.protection.partner.outlook.cn;
 envelope-from=joshua.yeong@starfivetech.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=starfivetech.com
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn
 (mail-bjschn02on2070c.outbound.protection.partner.outlook.cn
 [IPv6:2406:e500:4440:2::70c])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 1D750605E5
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 02:07:13 +0000 (UTC)
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0840.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:19::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Wed, 23 Dec
 2026 02:06:45 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%6])
 with mapi id 15.21.0731.010; Wed, 23 Dec 2026 02:06:45 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: Charles Perry <charles.perry@microchip.com>
CC: "u-boot@lists.u-boot-project.org" <u-boot@lists.u-boot-project.org>,
 "trini@konsulko.com" <trini@konsulko.com>, "leo.liang@sifive.com"
 <leo.liang@sifive.com>
Subject: Re: [PATCH 1/2] firmware: rpmi: Allow RPMI in SPL
Thread-Topic: [PATCH 1/2] firmware: rpmi: Allow RPMI in SPL
Thread-Index: AQHdkekDu30nUns920aMUlWO8p5ZjLdpxT6AgAAbdIA=
Date: Wed, 23 Dec 2026 02:06:45 +0000
Message-ID: <31a3e32a-702c-4c3a-b8c9-aa31052a9a75@starfivetech.com>
References: <20261222074929.485294-1-joshua.yeong@starfivetech.com>
 <20261222074929.485294-2-joshua.yeong@starfivetech.com>
 <aysVraTuvkFONUrT@MON-LT-C78453.mchp-main.com>
In-Reply-To: <aysVraTuvkFONUrT@MON-LT-C78453.mchp-main.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BJXPR01MB0535:EE_|BJXPR01MB0840:EE_
x-ms-office365-filtering-correlation-id: 1517b9bd-c1fb-46ab-7c59-08df60996571
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|366016|22082099003|18002099003|38070700021|10067099003|261021121427099003|261021123027099003|261022075727099003|261009223027099003|261102123227099003|261026140227099003|261028144727099003|261022115727099003|261022105027099003|4143699003|56012099006|13003099007|3023799007;
x-microsoft-antispam-message-info: 6ekRICkieR1LwfKjxQUT3+De0I5Ckiba4UrpVs193nFFCneXCkHnEGGi+JJ7WAx/GctKUKigN03dmoSoxXm19CalYxLbTdI67GaqsRnFpYzxqnBQtdUCytItzysxOlGaBbAepQvXf6TZdrQdAi+8EHcZVGf813+IzUNDIOeKMx0rya7wZXmXzTkXebSJpRZIYaD/mSdc0+7oKVTkzM6Kr0rOGegs2J6QBGo73YxR+j1pzXlZmO5xf6v9EukEGkUlrrQPgpRJ0laNE/UeRP/pCn7gN3otrlQJ/OvTHZuIaXB/HbIjz/H9EKZ9+1yBBYYDSKXEMOngtxVXtpedQHCGeVIZJK4mZwboNKD8B5XrauRgfsI2C5pttKI7r5w9uhEIAdjtoOLkQwlhlds7xhO6msTI1fGVuGLYwAm6sHoJfAzmc+AuATCIfj0orstyYR+6W9gvl3OxQ2IwGsKADZojf+mdpJGsHM/4nnaV9CWSIPImDisZsLKzck8fKpxUpRD9et92oZgEni+Pcbwbrhm0UvRqpdM5qeHgdWeuQNP2qg17McmnGZltHJJyHZ3Ehvhm
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(22082099003)(18002099003)(38070700021)(10067099003)(261021121427099003)(261021123027099003)(261022075727099003)(261009223027099003)(261102123227099003)(261026140227099003)(261028144727099003)(261022115727099003)(261022105027099003)(4143699003)(56012099006)(13003099007)(3023799007);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?cXhjYXZxZlREYUNpS2RuZldSa1NESXdxUUIrd2kyOE9UZ3ZjTHpqRStGUVlS?=
 =?utf-8?B?NGs1Z1lEWmdjaG9RRUxFcU1XelQ4TEhKeGJGVkxFQTB5aE9zWmtPWlFKQWlp?=
 =?utf-8?B?d09sYzc0dEtMR0pSNklGd3lSK1E2dmlYenB3d0J5cGx0Smk5UDRIU0V5aUJi?=
 =?utf-8?B?cGUyRUVUT1dxSW5kMjRaM1FCK1ZXdnVMRTdjbWZVZ2JSWk81bFlzNmNsTjlZ?=
 =?utf-8?B?UUZ1K0Y3OWlHMHd0LzlFdmlEcFEybUhuZkVmaE5kblNIZkhSdGZacUx1MDhx?=
 =?utf-8?B?ekVEZzdLY3EwdWtKT0pGMEo0L3lmeFc3Y2RoNFhhRkVJV0xLSkN0enh3R0E5?=
 =?utf-8?B?WmZRL2xSK3ptT1ZjQ0JPeG5IL0JrRnA3blJLWmJldG9pdnZKV2FqRGVRR2xz?=
 =?utf-8?B?cERzQ3NadVNSQnh0VnB4d3I2SE9aRVZpSzNrb0NwdWtWM2hBQWpKU2xtSWVL?=
 =?utf-8?B?bktpYmdzWTZGTkRCVU93R3gxTzRhdFQ5UEEzRzB2VkZBcWFLZmpFQ1ZNN3RO?=
 =?utf-8?B?VGlNdlVCQTdaS3lGejVLWlRLNXBRVWNpSDVpTCtCbXE3SzRrMWFlWXJ0ZWht?=
 =?utf-8?B?b3luZzA2dTlMeEhhSGZITzRLbjVpTkk1aEkvN3Y5Q0JzQkV3TVVPZlpVUFg0?=
 =?utf-8?B?QlhzTlhGUm8zWWVzRVpkb2FiTEVjVXd1VE9mbkxrbHhDek8xWmt3Nk0rV2Uy?=
 =?utf-8?B?TzB2UGZVVGJkUU1YamkzWU9zdzJEWnNTYTQ5Tm10OFd1dElzbVBNSmR6QldZ?=
 =?utf-8?B?eWtmV1VCQWxLTlFIakFlWUxCdDZ6OVVuK1FVUWpTY0VzbjNueUE3azNERU1o?=
 =?utf-8?B?Smg3TnNmOVp0eDVWR0V4bnBOTkdsVUgvUGxEeUUwdWt5OFFhaW04NzZUZjFw?=
 =?utf-8?B?R1h4Qnl6WjFoUW4xN09HRlY1SVpSQ3d4NkoyVHB4czE5UWM0M3pCaE5rT2M2?=
 =?utf-8?B?d3Exb0RIOVpwN21XbFl2UmtmbHFxVGxyZ3U4YWZPRGlWVUF6N0VFSGZ1dmJu?=
 =?utf-8?B?OUJMRHRLNk9GMTVsWmJlUjdpNVB0bW1lSFdMaEZiSk9vTkZzbmxHWmtUSU5B?=
 =?utf-8?B?a3ZXemxUaDhVTmlJZnF6L0FXa09tKzVnZTg3R3l5aUU5VFFVOUdGdVhHcERH?=
 =?utf-8?B?VWhvZTVmejdLN1BQdTdrVEptV3BVMk12QXRzdHl5bGxsN2NTOW5aU1VpTnYw?=
 =?utf-8?B?V3BSc1c5bHZidXdzdSt1c0ZXL25lMDR5VHRlU0pLMlNPclJPWTBoT1hja2tn?=
 =?utf-8?B?TElrUzFkaXpGK0xEU0N3L2l5TmNOU0FmbG9VdHJjZVpnQTVJRXBFVVhGVGwz?=
 =?utf-8?B?dGZ4LzQ5dTl3aEFUZjRsYUpNUUgzdTZpR3A2M3Z4dUFSOWQwRFhxNXdZVkxo?=
 =?utf-8?B?TTc5cTBKRDhkOXpQVzJZNFVvQWxTcXRFY1Z4VXU5Rk1yWmhDQU5QNWVyLzlM?=
 =?utf-8?B?VUM4MGJQNzJFTWlRNzY1YlBiRUR3STBYNHdqQnIyZFRocHRXNGRKRXFURGdx?=
 =?utf-8?B?bWViWUF1OWkyZldMQXRpT3g2RVhIbTZ0L0d3aVNucEFEK0tyY2xFd0xud1Vx?=
 =?utf-8?B?cHRZRlgvVUJUN2kvWUhnc0lpb1A0Uy93ZDdzUjdxaVdHRmFoKy9tb2REY09U?=
 =?utf-8?B?aktFenpKZlBjMGVOeHRHMDA5NXFCNTUrRmRwaDEwWi96Qk9kdkE5YnRnVDY4?=
 =?utf-8?B?QzFaN2U5UkNTUVRYRjg3VkRBTFRNcEZrYldtVjlNZWFUSmw3cUVrc2hoY09P?=
 =?utf-8?B?aXdOKzcxZ05RV0V3VS9mZVZHR0x3TXFBemk1QVNyeHZJajZEVWxSYVBVa1Nh?=
 =?utf-8?B?TVRwRjJJL2RBQ0wyejBtUkduRWhjeFd3OWtGQ2NDSTc1My9sUEVDTk9RWFpX?=
 =?utf-8?B?NFdEWm1rV3JzNDZMTHFJZHU5R3BpUWF1M2dFT0xhck5ZeHlwRTVyYmRxQ0Ru?=
 =?utf-8?B?S0lMeUtwQUlENDRCOXVIUzl5RkhIdXN4SG1WbGJycURVeGwvTGpNbWs2WmlC?=
 =?utf-8?B?dk0xSC9wQ1E0Nm8rT1dEaURzTDBmd1NPZUNMR1M3L3dxejZYMEgvM3liekdD?=
 =?utf-8?B?VnZaM0lGcElkWmtmeHNOOVIrV0pVVmFlRHRrME5Ob1FUNndndHhqQ0UrdzZm?=
 =?utf-8?B?b1B1M2FNZmlGV1dBNGlhd3p2L0xhY2czNy9iTjBuV3FDUiszeXhWWTU4bU9U?=
 =?utf-8?B?OTBoaVRoK3pwNTNNRDVPMjEvcFZPeWp6enFkSEdZdGJJd1l3STlnL0pvWUZM?=
 =?utf-8?B?RktPb1FuV2FJc1k1RWp1eDhvTEZBNjZZUXNVRitZWWhXVjZ0Tm5wcnIrYjhP?=
 =?utf-8?B?aDJFd0ZTdWhSNUdicExVTmNQTUJPaGF4TkdWeHpaWHpVMHJTa0NpUT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <3783C7DE17AD544F92F4DA4183F74074@CHNPR01.prod.partner.outlook.cn>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-Network-Message-Id: 1517b9bd-c1fb-46ab-7c59-08df60996571
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 02:06:45.7595 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: s2t8m/ZYX5yHvytRbBc+0Oa285FJRrmGFH+rpFjk92nhY/FzN+jQ6f5pAEqvI58VhxAP0jQ0m+e1maN1TEdXVl1DP/A+pP3b0ZtmXtVM7vY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJXPR01MB0840
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMjMtRGVjLTIwMjYgODoyOCBBTSwgQ2hhcmxlcyBQZXJyeSB3cm90ZToNCj4gSGVsbG8gSm9z
aHVhLA0KPiANCj4gT24gVHVlLCBEZWMgMjIsIDIwMjYgYXQgMDM6NDk6MjdQTSArMDgwMCwgSm9z
aHVhIFllb25nIHdyb3RlOg0KPj4gUlBNSV9TSE1FTSBidWlsZHMgdGhlIHNoYXJlZCBtZW1vcnkg
dHJhbnNwb3J0IGZvciBTUEwgYW5kIFUtQm9vdCBwcm9wZXINCj4+IGFsaWtlLiBXaXRoIGFuIFNQ
TCBpbiBNLW1vZGUgYW5kIFUtQm9vdCBwcm9wZXIgaW4gUy1tb2RlLCBvbmx5IFNQTCBtYXkNCj4+
IHVzZSBpdDogYWZ0ZXIgU1BMIHRoZSBxdWV1ZXMgYmVsb25nIHRvIHRoZSBTQkkgaW1wbGVtZW50
YXRpb24sIGFuZA0KPj4gVS1Cb290IHByb3BlciBnb2VzIHRocm91Z2ggU0JJIE1QWFkuDQo+IA0K
PiBXaGF0IHByb2JsZW0gYXJlIHlvdSB0cnlpbmcgdG8gc29sdmU/DQo+IA0KPiBBcmUgeW91IHRy
eWluZyB0byBnZXQgcnBtaS1zaG1lbSBpbiBTUEwgb3IgYXJlIHlvdSB0cnlpbmcgbGVhdmUgcnBt
aS1zaG1lbQ0KPiBvdXQgb2YgVS1Cb290IHByb3Blcj8NCj4gDQoNCkhpIENoYXJsZXMsDQoNCkJv
dGgsIGluIFNQTCAoTS1Nb2RlKSwgT3BlblNCSSBtYXkgbm90IGdldCBpbml0aWFsaXplZCwgaW4g
U3RhckZpdmUgSkhCMTAwDQpjYXNlIHdlIGFyZSB1c2luZyBSUE1JIHRvIHNlbmQgc29tZSBpbnRl
cm5hbCBzZWN1cml0eSBzZXJ2aWNlcyB0byBnZXQgaW5mbw0KZnJvbSBQdUMuIFdoZW4gT3BlblNC
SSBpcyByYW4sIHRoZSBSUE1JIHNobWVtIHNob3VsZCBzdHJpY3RseSBvbmx5IHRha2VuDQpjYXJl
IG9mIGJ5IE9wZW5TQkkgbm90IFUtQm9vdCBQcm9wZXIuDQoNCj4+DQo+PiBBZGQgU1BMX1JQTUlf
RklSTVdBUkUgYW5kIFNQTF9SUE1JX1NITUVNLCBzbyB0aGF0IGVhY2ggcGhhc2Ugc2VsZWN0cyBp
dHMNCj4+IG93biB0cmFuc3BvcnQuDQo+Pg0KPj4gU2lnbmVkLW9mZi1ieTogSm9zaHVhIFllb25n
IDxqb3NodWEueWVvbmdAc3RhcmZpdmV0ZWNoLmNvbT4NCj4+IC0tLQ0KPj4gIGRyaXZlcnMvZmly
bXdhcmUvTWFrZWZpbGUgICAgICB8ICAyICstDQo+PiAgZHJpdmVycy9maXJtd2FyZS9ycG1pL0tj
b25maWcgIHwgMTggKysrKysrKysrKysrKysrKysrDQo+PiAgZHJpdmVycy9maXJtd2FyZS9ycG1p
L01ha2VmaWxlIHwgIDIgKy0NCj4+ICAzIGZpbGVzIGNoYW5nZWQsIDIwIGluc2VydGlvbnMoKyks
IDIgZGVsZXRpb25zKC0pDQo+Pg0KPj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvZmlybXdhcmUvTWFr
ZWZpbGUgYi9kcml2ZXJzL2Zpcm13YXJlL01ha2VmaWxlDQo+PiBpbmRleCA3ZDdiMDlhNWQzOS4u
Y2Y5NjQ4ZTZlYzAgMTAwNjQ0DQo+PiAtLS0gYS9kcml2ZXJzL2Zpcm13YXJlL01ha2VmaWxlDQo+
PiArKysgYi9kcml2ZXJzL2Zpcm13YXJlL01ha2VmaWxlDQo+PiBAQCAtNCw0ICs0LDQgQEAgb2Jq
LSQoQ09ORklHX1RJX1NDSV9QUk9UT0NPTCkJKz0gdGlfc2NpLm8NCj4+ICBvYmotJChDT05GSUdf
U0FOREJPWCkJCSs9IGZpcm13YXJlLXNhbmRib3gubw0KPj4gIG9iai0kKENPTkZJR19aWU5RTVBf
RklSTVdBUkUpCSs9IGZpcm13YXJlLXp5bnFtcC5vDQo+PiAgb2JqLSQoQ09ORklHX1NDTUlfRklS
TVdBUkUpCSs9IHNjbWkvDQo+PiAtb2JqLSQoQ09ORklHX1JQTUlfRklSTVdBUkUpCSs9IHJwbWkv
DQo+PiArb2JqLSQoQ09ORklHXyQoUEhBU0VfKVJQTUlfRklSTVdBUkUpCSs9IHJwbWkvDQo+PiBk
aWZmIC0tZ2l0IGEvZHJpdmVycy9maXJtd2FyZS9ycG1pL0tjb25maWcgYi9kcml2ZXJzL2Zpcm13
YXJlL3JwbWkvS2NvbmZpZw0KPj4gaW5kZXggYzZhNmI2ZmU2MWQuLjE0MDA5OGY0ODdmIDEwMDY0
NA0KPj4gLS0tIGEvZHJpdmVycy9maXJtd2FyZS9ycG1pL0tjb25maWcNCj4+ICsrKyBiL2RyaXZl
cnMvZmlybXdhcmUvcnBtaS9LY29uZmlnDQo+PiBAQCAtOSw2ICs5LDE2IEBAIGNvbmZpZyBSUE1J
X0ZJUk1XQVJFDQo+PiAgCSAgcGxhdGZvcm0gbWljcm9jb250cm9sbGVyIChQdUMpLiBUaGUgUlBN
SSBzcGVjaWZpY2F0aW9uIGlzIGF2YWlsYWJsZQ0KPj4gIAkgIGF0OiBodHRwczovL2dpdGh1Yi5j
b20vcmlzY3Ytbm9uLWlzYS9yaXNjdi1ycG1pDQo+PiAgDQo+PiArY29uZmlnIFNQTF9SUE1JX0ZJ
Uk1XQVJFDQo+PiArCWJvb2wgIkVuYWJsZSBSUE1JIHN1cHBvcnQgaW4gU1BMIg0KPj4gKwlkZXBl
bmRzIG9uIFNQTCAmJiBSUE1JX0ZJUk1XQVJFDQo+PiArCWRlcGVuZHMgb24gU1BMX0RNICYmIFNQ
TF9PRl9DT05UUk9MDQo+PiArCXNlbGVjdCBTUExfRklSTVdBUkUNCj4+ICsJaGVscA0KPj4gKwkg
IEVuYWJsZSBSUE1JIHN1cHBvcnQgaW4gU1BMLCBmb3IgcGxhdGZvcm1zIHdoZXJlIFNQTCBhbHJl
YWR5IG5lZWRzDQo+PiArCSAgdGhlIHNlcnZpY2VzIG9mIHRoZSBQdUMsIGZvciBleGFtcGxlIHRv
IGF1dGhlbnRpY2F0ZSB0aGUgaW1hZ2VzIGl0DQo+PiArCSAgbG9hZHMuDQo+PiArDQo+IA0KPiBJ
IHRoaW5rIHRoaXMgb25lIGlzIGFsd2F5cyByZWR1bmRhbnQgd2l0aCBDT05GSUdfU1BMX0ZJUk1X
QVJFLg0KDQpZb3UgbWVhbiB0byByZW1vdmVkICdzZWxlY3QgU1BMX0ZJUk1XQVJFJz8gSSBjYW4g
Z2V0IHRoaXMgcmVtb3ZlIGl0DQoNCg0KPiANCj4+ICBjb25maWcgUlBNSV9TQklfTVBYWQ0KPj4g
IAlib29sICJSUE1JIG92ZXIgU0JJIE1QWFkgdHJhbnNwb3J0Ig0KPj4gIAlkZXBlbmRzIG9uIFJQ
TUlfRklSTVdBUkUgJiYgU0JJDQo+PiBAQCAtMzIsMyArNDIsMTEgQEAgY29uZmlnIFJQTUlfU0hN
RU0NCj4+ICAJICBFbmFibGUgc3VwcG9ydCBmb3IgdHJhbnNwb3J0IG9mIFJQTUkgbWVzc2FnZXMg
b3ZlciBzaGFyZWQgbWVtb3J5IGFzDQo+PiAgCSAgZGVzY3JpYmVkIGluIGNoYXB0ZXIgMiBvZiB0
aGUgUlBNSSBzcGVjaWZpY2F0aW9uLCBhdmFpbGFibGUgYXQ6DQo+PiAgCSAgaHR0cHM6Ly9naXRo
dWIuY29tL3Jpc2N2LW5vbi1pc2EvcmlzY3YtcnBtaQ0KPj4gKw0KPj4gK2NvbmZpZyBTUExfUlBN
SV9TSE1FTQ0KPj4gKwlib29sICJSUE1JIG92ZXIgc2hhcmVkIG1lbW9yeSB0cmFuc3BvcnQgaW4g
U1BMIg0KPj4gKwlkZXBlbmRzIG9uIFNQTF9SUE1JX0ZJUk1XQVJFDQo+PiArCWhlbHANCj4+ICsJ
ICBFbmFibGUgdGhlIHNoYXJlZCBtZW1vcnkgdHJhbnNwb3J0IGluIFNQTC4gQW4gU1BMIHRoYXQg
cnVucyBpbg0KPj4gKwkgIE0tbW9kZSBjb21lcyBiZWZvcmUgdGhlIFNCSSBpbXBsZW1lbnRhdGlv
biwgc28gaXQgaGFzIHRvIHJlYWNoIHRoZQ0KPj4gKwkgIFB1QyBkaXJlY3RseS4gVS1Cb290IHBy
b3BlciBjYW4gdXNlIHRoZSBTQkkgTVBYWSB0cmFuc3BvcnQuDQo+PiBkaWZmIC0tZ2l0IGEvZHJp
dmVycy9maXJtd2FyZS9ycG1pL01ha2VmaWxlIGIvZHJpdmVycy9maXJtd2FyZS9ycG1pL01ha2Vm
aWxlDQo+PiBpbmRleCA3YzRlZDc1NWY4MC4uMGY0NjgxYmQ1YWQgMTAwNjQ0DQo+PiAtLS0gYS9k
cml2ZXJzL2Zpcm13YXJlL3JwbWkvTWFrZWZpbGUNCj4+ICsrKyBiL2RyaXZlcnMvZmlybXdhcmUv
cnBtaS9NYWtlZmlsZQ0KPj4gQEAgLTIsNSArMiw1IEBAIG9iai15CSs9IHJwbWktdWNsYXNzLm8N
Cj4+ICBpZmVxICgkKENPTkZJR18kKFBIQVNFXylSSVNDVl9TTU9ERSkseSkNCj4+ICBvYmotJChD
T05GSUdfUlBNSV9TQklfTVBYWSkgKz0gcnBtaS1zYmktbXB4eS5vDQo+PiAgZW5kaWYNCj4+IC1v
YmotJChDT05GSUdfUlBNSV9TSE1FTSkgKz0gcnBtaS1zaG1lbS5vDQo+PiArb2JqLSQoQ09ORklH
XyQoUEhBU0VfKVJQTUlfU0hNRU0pICs9IHJwbWktc2htZW0ubw0KPj4gIG9iai0kKENPTkZJR19T
QU5EQk9YKQkrPSBycG1pLXNhbmRib3gubyBycG1pLXNhbmRib3gtY2xvY2subw0KPj4gLS0gDQo+
PiAyLjQzLjANCj4+DQo+IA0KDQo=
