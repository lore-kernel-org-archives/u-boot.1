Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5A0D606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 11:29:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=pDvKwb92
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 60A4E60FE1;
	Fri, 18 Dec 2026 11:29:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9GV1jCEBiVSR; Fri, 18 Dec 2026 11:29:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7957E60FAD
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797593386;
	b=q7g8p1moY1/N2Dt154IzJXl9oYKH598i3KwRvrPN6+3PPdlir90CyEWIHlaQ0aAHUeo+
	 rM17BvWINIQaORntSJP7WivzazW+H0z9erRhPeOH3X1wP4xpA4urGmzcWseEDd4d+X+dQ
	 ct7D19Ere/abLhtX2dzyukq+aob1yoPYFO7kiAhpVf5kk1CHj9lL1G4lMf8BFX/UR1yFT
	 73xGA//fz/5T/iwgUXpbikkQuLZaNABH7XnkXh8AXnutJPmVwkXF8sIu8hLGvF1qZNSMj
	 YopljS7p+cyrzjdLzYQOzS/9pxJfHrfwp01LEZeeKqTLG98MGPRMNiW4X7MRDpLRFsA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797593386;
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
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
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
	bh=MlWs0xC04bPaQfnd5kDPeee9Zxe+mtcx+fg1BCliauE=;
	b=DFjPTAxdJVIMZnIoFvzzYn/Rh1ul9pD2F3ENdcWTDS8WiTSwUXgGrqlEORfmEw+GWE6j
	 DbtPEQ25XY8VxLj9ywrC3J5ssNBGUdHiNbWW9LZKOvkeBBxJejoVqw8ZIKIQrhHZE2LcT
	 B7T9b8qZTRoOn7wIShw/L8lDlhASRBx9SRYZDtiESstU6MtYEZLj23SHG5iHi6LeGG58y
	 F0r+1rhvqH4h87SBThM404Os/1BtixtrH0uyYsIWSlfRCgDyuk1nPx9ihuPXMk27pJ8Ej
	 zrUeuUmrHL+Nh7f2Ndly4AKupTiUS3ttVx4q0poWSNLscQiVYKkxqwXYu0PWb5Chagw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=starfivetech.com;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797593386;
	bh=MlWs0xC04bPaQfnd5kDPeee9Zxe+mtcx+fg1BCliauE=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pDvKwb921hQ70hNTRHiNOJ2Q5aaZ2tF2uUcJj3iAVjKT8kdCovU7ebm+xiHLiqexy
	 ZCkEISD9Wh8fnmhe+eklwLTU/YCbJCCETpG/BBF4sbsLh1G/2SnlGFkM3V6q73NPLp
	 HOz4O1cxzRWjE7caK/LIk7wtwK+wZa7Q64h12akBTu76a2lGGcQ9hchLpvxl6ceEbt
	 8qcPTHkHlRjqXu7i0+4wdgB4vPEIBUu4WqS8cn0vLMVEEhpXXMfd5VOG75sJv0ExCe
	 QZvuFsm7DbrA6aYFOcOpGe7jnUavyRgONF6oJuCC0KVhApwmO2wvOwnqogqvK2h5Hn
	 u3by5b1QJgwjg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7957E60FAD;
	Fri, 18 Dec 2026 11:29:46 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id EE901D3
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 11:29:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D442D607D4
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 11:29:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qkMBx_j9uTAk for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 11:29:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 520C06068A
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2406:e500:4440:2::710"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2406:e500:4440:2::710;
 helo=chn02-bjs-obe.outbound.protection.partner.outlook.cn;
 envelope-from=joshua.yeong@starfivetech.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=starfivetech.com
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn
 (mail-bjschn02on20710.outbound.protection.partner.outlook.cn
 [IPv6:2406:e500:4440:2::710])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 520C06068A
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 11:29:36 +0000 (UTC)
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0807.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1b::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Fri, 18 Dec
 2026 11:29:28 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%5])
 with mapi id 15.21.0688.018; Fri, 18 Dec 2026 11:29:28 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
 "u-boot@lists.u-boot-project.org" <u-boot@lists.u-boot-project.org>
CC: "trini@konsulko.com" <trini@konsulko.com>, "bhupesh.linux@gmail.com"
 <bhupesh.linux@gmail.com>, "n-francis@ti.com" <n-francis@ti.com>
Subject: RE: [PATCH 0/2] ufs: Descriptor writes and logical unit configuration
Thread-Topic: [PATCH 0/2] ufs: Descriptor writes and logical unit configuration
Thread-Index: AQHdjlfUCgybIOPNQUS0nw5VkG4nMbdigCKAgAAoHQA=
Date: Fri, 18 Dec 2026 11:29:28 +0000
Message-ID: <BJXPR01MB0535D7CAD82A364E6E30B376F95C2@BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn>
References: <20261217185239.974023-1-joshua.yeong@starfivetech.com>
 <72da55af-a96e-4add-b44a-45891eed850d@linaro.org>
In-Reply-To: <72da55af-a96e-4add-b44a-45891eed850d@linaro.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BJXPR01MB0535:EE_|BJXPR01MB0807:EE_
x-ms-office365-filtering-correlation-id: ae45e90c-b0ff-4b3a-eef1-08df5cfa2d70
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|4143699003|56012099006|261009223027099003|6133799003|3023799007|38070700021|18002099003|22082099003|261022075727099003|261021121427099003|261102123227099003|261022105027099003|261028144727099003|261026140227099003|10067099003;
x-microsoft-antispam-message-info: zNDU6dEOymtJM6xQqe/xWvkMgcfFDIQPYtCbJBWe0jq+LYgiMjB8z3wfLkv119+Z4V0bf1cMWHd07iqhhJILISYXNRxIy76UtY9hO4lNY5z384WcdJIqARNmG59P/dynUXG0Pmq9qRsVdmBCJMAdjcq6M9yp0S6u0N5XAV3TBMr5Ts0X/TqXLm5R361D5vbJFgtNgmVczQHVh9QM8CTXRX/wdg61RKjkWMKMHoI36aHH1PaVObWrAavbkjzl7FJ3W6JltWDuZr3OtvEyKLN8tAsDA6rvSmVe0K9PolmeXGhVqMIwVPgaei2ODxKLfmzoIcHCkAUrXWX9EbQsh3n1xSxKIXtvP7Cq1i3V9XxSrw8ASuwlkO4qWFigFoYzmM8bzW7KUSSAOjPvJcau0hPv84cbO2LkNjSR2BGDs4W4wjesRocyeHi7uEhyP6nxAVT9kxTTzQy0mP29Oz1evOMLd1k4U4o0mz16v8+5hZoL6jUAJDSgerCgwg74YnPzJkfSf27267tt80FIVdRcK3AlQdNpUIYfOTgTCCMM1tY8pc8ljzMBXvmPRnw16XSQvUgv
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(4143699003)(56012099006)(261009223027099003)(6133799003)(3023799007)(38070700021)(18002099003)(22082099003)(261022075727099003)(261021121427099003)(261102123227099003)(261022105027099003)(261028144727099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?RDlBYWZUZytZQnIwYUtldWZCNTNnZlYwSWtaMVF5UFNwRy8yMWxnZHBaUC96?=
 =?utf-8?B?MkROU0pFSE9EMUVSRzBxOFpTMXdqLzVEUGc0ZE0rUGNMeEVoTkhaQzVQNGpN?=
 =?utf-8?B?VjMvbXg3R2xTemJZeXc2OXR5V2xJcHg5ZHhmNFYvMlpad1ZOTytqV05yV0Ev?=
 =?utf-8?B?MHlVWE4rcXo1ZWFKNjJ0aXo4U3lJZ2gxbE10M3R3UEdpRk55OGN5ZUs2MFpN?=
 =?utf-8?B?K0FxZ21kNWgyYTdyNFU3a1hDYmNsSFlkVHhFLy95bVpCZWVoaWVLZ0JKUXZl?=
 =?utf-8?B?bmxkYXowdmIzeEkzY3JJMGdEMjBnV1Q0NUNUcVVLWWE4QUZVV21xWjJ0TXVo?=
 =?utf-8?B?dkRrZUR0THBEaGFKVVg5WWN3U2psUzNqWVlVQ2x1NWF5czVsS2kydm9CUWZh?=
 =?utf-8?B?SHMwWk02ajB3N2lkZHg0a25sNDBudDcvYkpEa0hLQkh4M3RlM2VhOCt3bHBr?=
 =?utf-8?B?LzdYTWNOcFdPcG9FSllnWEhQYVBtdVRSOWZ0dkhUdVE3OGFBZjErZ1I4ZTVG?=
 =?utf-8?B?QlNQWlpOTWlRT0RkSzBnYnljU24zNldLYWVNenh4cmNnZ3RYNkZuTURSQTZG?=
 =?utf-8?B?b0JjTk5oSHY2YktqOFI3TDNCZVo0dlFuNTFZem81SW1xV2NaYWdxdi85V0dt?=
 =?utf-8?B?aTlOeGNiWDA2dXFoN09lQktZYUplNWR4RzVTeTc1V1RnZ0hQMmNyTE1rY3g4?=
 =?utf-8?B?VnRtR1ZtazdhVm9tZG9YSjcvbUpyVlJjWlo0UGdsUlU0dlN4SUg3UnRsS2Y5?=
 =?utf-8?B?Qk9JQ0l2ZlUxczZWTysyNFg4S00yaThBQUFXMmlZWWJHSnVXWUNpMkRLcDNC?=
 =?utf-8?B?eVgwaUNhd3dXTnVZS1Y5YmtEeFFWa2ZZOWdENzVzQm0vVENEb1lraGV2MVU4?=
 =?utf-8?B?N3lJc1BiOEROVmhOc3lPWkFVdkxWQ0tnT3REYlowL0dRYUZlMm9sNWJKbFI1?=
 =?utf-8?B?d0hyb0tJTURCaTFYaWFEVjJPSkxTejVDalBxc3hkSHlkN1RDeS9TT0tUQThw?=
 =?utf-8?B?bHJ4Mm53Yjh4bmFWc0FQUVpoVXBGa1NQaTN2c2oxTG1pL0Nsb3RKa010dWhP?=
 =?utf-8?B?NGlCNFBVcUJUamJ2emlkSVBGWDdEdDRENEZHOW1kY1J4bzN1QnRNcFU2NFF4?=
 =?utf-8?B?RS9jSXVldXZTSHYvMkkrY2NoQWtIelE4OGMxNTNrdW5Jc1VjbDgwRGhrdXZ1?=
 =?utf-8?B?aEFDV1huWlh1Yy9HeUNETENXa3B5LzkwLzZrSzI1bzIwYSswQ296c21hK1BI?=
 =?utf-8?B?NGtITEVZcWd2M0ZRK01WMFJZall0TTdaUUdBTUpMWTRXbVRKVkg0WGVMQTdy?=
 =?utf-8?B?Kzd0OTUvcVRwRXJXdnI0VFBVSXN4UTZwZVhOcTZZeW5sNFM4czhQc1FGTUlw?=
 =?utf-8?B?RUJYRDRseG9YZGVDNzB5UEIySVA3amg2N2QvRHdjRWE0dW1OeVB4OHlBdGlj?=
 =?utf-8?B?MmY4MjhaM2RzVkRGQzBuVXRGTGlHWFY3V0pZTDVpTWVxa2FySGltaVpuMUxM?=
 =?utf-8?B?U2l2ejdranFjZGRUSlRjYmRiNFU0cHNkOXlkeEUxeVF0YzhOWjBOLy9iamhm?=
 =?utf-8?B?QkpkK3JiVGcyVXp2VDJ2bnlDL1NhSzBPcm96bUhmTWlDQ25BQzhtcmRtaE1z?=
 =?utf-8?B?Y0lsMmEwUUpuQitBNHN0aEt1ako3SE9yUnZUVndkUWloeVZiaGw3ZWdNQUVP?=
 =?utf-8?B?ZXVFSFVjc1cxTTk4Z0U4WitKbXFqSFF6cy9XK3cxVU8wS0h2MHNodmp2b2Q5?=
 =?utf-8?B?d1hpYzFxTExEMnBmeDNVZnZiSjQvVnNsdmRUMGpmeE10Y1k1b3Roby8xeHRT?=
 =?utf-8?B?ZTZVYUFVT2FuY0xQeVhjSGcvWjJlSFZhWG9lNmtmV29ZdTBIbDduVFRmc3lO?=
 =?utf-8?B?bWJZUXZoQ3kwOEE4QklFWGM2clNzeUdYL0FPN0FydnhrNnYyamtBNCtMdmVZ?=
 =?utf-8?B?R0lpdlZremdacEY2Y0txNkR1elcvVmVUWVN2c1k4MVp2V0ZBUGdLdi9vTndF?=
 =?utf-8?B?WDh4eFc5S3c5ckZTQURQMWI1VHNBdlVSd1YwY0k5NWdyQ0dxSFF1S3pueHRC?=
 =?utf-8?B?dk5IQlJpNHVFaTUwUEZ1R1pDeWprMi8vYStkSXFEaS9SMmo0QlVKNGJTQmN2?=
 =?utf-8?B?QmFQVG1WNWttL1NNY01IbkhIbXU4L0NpU3FUcFUveS9rL2cyTHdIMjZEVnly?=
 =?utf-8?B?QXk3aldiT2RmWHJJT1FSc0pMR1U5WHZieVpNUHlMdzY3UGEyQkYrbkc3TE5j?=
 =?utf-8?B?REUyQlhGN3pMNmlQbkcvSXJ6b1NQMlp5VEtwWisrZ1h5R0lHVU9FQkhsMW4z?=
 =?utf-8?B?WVVkNk9XbFprMGRLa0VKNU8va2Uyc0Z0dnZaNXpSR1lhbnU0dzZlMFJvU05D?=
 =?utf-8?Q?6La/exepBJahnTCg=3D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-Network-Message-Id: ae45e90c-b0ff-4b3a-eef1-08df5cfa2d70
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 11:29:28.3399 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: SaL0XGYiF02k8QAf46itY0hY9mzUQze9nVvj9zedTUn0+mTQIMFivgU+QLUzc1BTj19Fgd05k1L7yuuoNXY5EaA6RA6rGINfQKIZVG/IIQM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJXPR01MB0807
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgTmVpbA0KDQpPbiBGcmksIERlYyAxOCwgMjAyNiBhdCAxMDowMTo0N0FNICswMTAwLCBuZWls
LmFybXN0cm9uZ0BsaW5hcm8ub3JnIDxuZWlsLmFybXN0cm9uZ0BsaW5hcm8ub3JnPiB3cm90ZToN
Cj4gT24gMTIvMTcvMjYgMTk6NTIsIEpvc2h1YSBZZW9uZyB3cm90ZToNCj4gPiBMZXQgYSBib2Fy
ZCBzZWUgYW5kIGNoYW5nZSB0aGUgbG9naWNhbCB1bml0IGxheW91dCBvZiBpdHMgVUZTIGRldmlj
ZQ0KPiA+IGZyb20gVS1Cb290Og0KPiA+IA0KPiA+IC0gUGF0Y2ggMSBhZGRzIGRlc2NyaXB0b3Ig
d3JpdGVzLCBhbmQgcmVhZHMgdGhlIGdlb21ldHJ5IGRlc2NyaXB0b3IgYXQNCj4gPiAgICBwcm9i
ZSBmb3IgdGhlIG51bWJlciBvZiBsb2dpY2FsIHVuaXRzIGFuZCB0aGUgcmF3IGNhcGFjaXR5Lg0K
PiA+IC0gUGF0Y2ggMiBhZGRzIGxpc3RpbmcsIGNyZWF0aW9uIGFuZCByZW1vdmFsIG9mIGxvZ2lj
YWwgdW5pdHMsIGJ5DQo+ID4gICAgcmVhZGluZyBhbmQgd3JpdGluZyBjb25maWd1cmF0aW9uIGRl
c2NyaXB0b3IgMC4NCj4gPiANCj4gPiBQcm9iZSBub3cgYWxzbyByZWFkcyB0aGUgZ2VvbWV0cnkg
ZGVzY3JpcHRvciwgYW5kIGEgZGV2aWNlIG9uIHdoaWNoDQo+ID4gdGhhdCBmYWlscyBubyBsb25n
ZXIgcHJvYmVzLg0KPiA+IA0KPiA+IERlcGVuZHMgb24gInNjc2k6IHVmczogU2VydmljZSBjeWNs
aWMgdGFza3MsIGFuZCB0d28gY2FjaGUgZml4ZXMiLA0KPiA+IHdob3NlIHBhdGNoIDMgbWFrZXMg
V1JJVEUgREVTQ1JJUFRPUiB3b3JrIG9uIGhvc3RzIHdpdGhvdXQgY29oZXJlbnQNCj4gPiBETUEu
IFRoZSB1ZnMgc3ViY29tbWFuZHMgdGhhdCBjYWxsIHRoZXNlIGZ1bmN0aW9ucyBhcmUgaW4gInVm
czogUlBNQiwNCj4gPiB3cml0ZSBwcm90ZWN0aW9uIGFuZCB0aGUgdWZzIHN1YmNvbW1hbmRzIi4N
Cj4NCj4gV2h5IG5vdCBhZGQgdGhlOg0KPiAgICB1ZnMgbGlzdCAgICAgICAgICAgICAgICAgICBz
aG93IHRoZSBsb2dpY2FsIHVuaXRzIGFuZCBSUE1CIHJlZ2lvbnMNCj4gICAgdWZzIGNyZWF0ZSAv
IHJlbW92ZSAgICAgICAgY29uZmlndXJlIGEgbG9naWNhbCB1bml0DQo+IHN1YmNvbW1hbmRzIGlu
IHRoaXMgcGF0Y2hzZXQgPw0KPg0KPiBOZWlsDQo+DQoNCkkgc3BsaXQgdGhlIFVGUyBlbmhhbmNl
bWVudCBpbnRvIDMgcGFydHMuIFRoZSBycG1iIGxpc3RpbmcgZmVhdHVyZSBpcyBpbiB0aGUgDQoz
cmQgc2VyaWVzIGxpc3RlZCBiZWxvdy4gV2FzIGhvcGluZyB0aGF0IHNtYWxsZXIgcGF0Y2ggc2Vy
aWVzIGNhbiANCmVhc2UgdGhlIHJldmlldyBhbmQgdXBzdHJlYW1pbmcgcHJvY2Vzcy4NCg0KaHR0
cHM6Ly9wYXRjaHdvcmsub3psYWJzLm9yZy9wcm9qZWN0L3Vib290L2xpc3QvP3Nlcmllcz01NDEw
NzgNCmh0dHBzOi8vcGF0Y2h3b3JrLm96bGFicy5vcmcvcHJvamVjdC91Ym9vdC9saXN0Lz9zZXJp
ZXM9NTQxMDc5DQpodHRwczovL3BhdGNod29yay5vemxhYnMub3JnL3Byb2plY3QvdWJvb3QvbGlz
dC8/c2VyaWVzPTU0MTA4MQ0KDQoNCj4gPiANCj4gPiBKb3NodWEgWWVvbmcgKDIpOg0KPiA+ICAg
IHVmczogQWRkIGRlc2NyaXB0b3Igd3JpdGVzIGFuZCByZWFkIHRoZSBnZW9tZXRyeSBkZXNjcmlw
dG9yDQo+ID4gICAgdWZzOiBBZGQgbG9naWNhbCB1bml0IGxpc3RpbmcsIGNyZWF0aW9uIGFuZCBy
ZW1vdmFsDQo+ID4gDQo+ID4gICBkcml2ZXJzL3Vmcy91ZnMtdWNsYXNzLmMgfCAyNzIgKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrDQo+ID4gICBkcml2ZXJzL3Vmcy91ZnMu
aCAgICAgICAgfCAgNzAgKysrKysrKysrKw0KPiA+ICAgaW5jbHVkZS91ZnMuaCAgICAgICAgICAg
IHwgIDM3ICsrKysrKw0KPiA+ICAgMyBmaWxlcyBjaGFuZ2VkLCAzNzkgaW5zZXJ0aW9ucygrKQ0K
PiA+IA0K
