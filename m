Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49A9D606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 14:10:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=htGP6M/U
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C1ACE822F3;
	Fri, 18 Dec 2026 14:10:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oarhX3ZDQeIq; Fri, 18 Dec 2026 14:10:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 63FC1822CB
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797603043;
	b=e4Q4qPSXGmsFWSUvIme3VG7LsQaQWz1e7MXnEfZh7GeOggYqyuTPNQzt+M5NNBdga0Q+
	 dvlsJ7X43BugYRX17nxPjYnPJp3I8GNogIuMw1QrplPt7wOOtf5s5wcSOJd7yG0NtZjDF
	 IUqibXZdEdp2+rDyYyraN2USclnk6OhiU+YEjn6Wb3VQeko47Ffri4e5po6rgjUdKXPIW
	 VuEDiJgBDtI+fcAHwOehCDI3P7a7rOh2Q1BKQ4+aM8i11AimhktEfXiiTL0wIjs1z9KCw
	 NASV41lwGVx+joF3I3WSOfWdq9XxRJA7JhKdGZ16yXXZxfiDmk+GLdt/fJiH2x1dP4A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797603043;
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
	bh=v3kJwrUzyMP9bG+Ij3f7KFixS2AQwzs64CpZ//fQgDk=;
	b=msyClahfBPEwcFeaDHHV+H7G6VdMGvUA3ktIRXsViFisb5D/tFwyTFSTGIq+y0VCfkxO
	 oXPbIewJR7jKEiU2SLnCKpZhJsoDX4ZIihyYzyuiuxumloy6Ugt/SYRzjMo2bbf1hDZWm
	 Y0S0c0npRxnRJNs1/jKlQ02tcBe1jXfxw98PnO7xxAGmpEZ0u8PdFoPZuWZwRMNemgIKH
	 mERbhOCWBWR8QZLiHnbFrsVXtL3v/+vPMOHcJosRKemz90nkyA5Bt39h3W1kLYJH8DvqM
	 /8dKga0gZzl4UGchT9b1sr9M/9IIKBVsmJHg0aGv27P8WihGimXDq50MucwelWEEi9w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797603043;
	bh=v3kJwrUzyMP9bG+Ij3f7KFixS2AQwzs64CpZ//fQgDk=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=htGP6M/Umyf0H29nI/2GRT/deiGONuIR5HbNOPDyCC4rDGECMRvK1/LzFkW6+KlH4
	 K7R2aYIahhIQ9j+wye7QejFMajhJ8DZYG43nPFZtOmb/XLjwOVA429W/iZ5XSjR1Ql
	 U7Mb0Wwvx1MFOH8yEkeu7rPZqjokugnzwx8bHLogZWALAr+/6+Lct5XFJYKR26IZPT
	 z7cUyCmVO+BAJXlDArEZHmOJy0l9mubH3yhuOvyBKw27kCHPaCnrI4dMnXQoH17hPZ
	 qUw5oWnQ9jxs98FAveBT/mQXBMTKIQBTE+zFp7VhyjAGYE8UmNyACf2xXpOdRj+t1P
	 eVJvb52s7Zw8g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 63FC1822CB;
	Fri, 18 Dec 2026 14:10:43 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 01BABF3
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 14:10:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id DC253607D4
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 14:10:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5Cd-AwOSgmap for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 14:10:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7FC40606A9
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2406:e500:4420:2::710"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2406:e500:4420:2::710;
 helo=chn02-sh0-obe.outbound.protection.partner.outlook.cn;
 envelope-from=joshua.yeong@starfivetech.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=starfivetech.com
Received: from CHN02-SH0-obe.outbound.protection.partner.outlook.cn
 (mail-sh0chn02on20710.outbound.protection.partner.outlook.cn
 [IPv6:2406:e500:4420:2::710])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7FC40606A9
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 14:10:31 +0000 (UTC)
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn (10.43.32.82) by
 BJXPR01MB0856.CHNPR01.prod.partner.outlook.cn (10.43.36.207) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.18; Fri, 18 Dec 2026 14:10:17 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%5])
 with mapi id 15.21.0688.018; Fri, 18 Dec 2026 14:10:17 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
 "u-boot@lists.u-boot-project.org" <u-boot@lists.u-boot-project.org>
CC: "trini@konsulko.com" <trini@konsulko.com>, "bhupesh.linux@gmail.com"
 <bhupesh.linux@gmail.com>, "n-francis@ti.com" <n-francis@ti.com>
Subject: RE: [PATCH 0/2] ufs: Descriptor writes and logical unit configuration
Thread-Topic: [PATCH 0/2] ufs: Descriptor writes and logical unit configuration
Thread-Index: AQHdjlfUCgybIOPNQUS0nw5VkG4nMbdigCKAgAAoHQCAACykAIAAAJoQ
Date: Fri, 18 Dec 2026 14:10:16 +0000
Message-ID: <BJXPR01MB053515B56968CD0E88480868F95C2@BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn>
References: <20261217185239.974023-1-joshua.yeong@starfivetech.com>
 <72da55af-a96e-4add-b44a-45891eed850d@linaro.org>
 <BJXPR01MB0535D7CAD82A364E6E30B376F95C2@BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn>
 <a1cbd56b-354f-4478-918b-2417890219d0@linaro.org>
In-Reply-To: <a1cbd56b-354f-4478-918b-2417890219d0@linaro.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BJXPR01MB0535:EE_|BJXPR01MB0856:EE_
x-ms-office365-filtering-correlation-id: 1cdde122-1ea4-42fc-fba0-08df5d10a47b
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|4143699003|6133799003|261009223027099003|3023799007|38070700021|22082099003|18002099003|56012099006|261028144727099003|261102123227099003|261021121427099003|261022075727099003|261026121527099003|261022105027099003|261026140227099003|10067099003;
x-microsoft-antispam-message-info: /yTCFkTAC0xLmq5/ssSJqsSoYyMjXRT25UP5TJWz4lIcx8PlNTn1gCs7fzhye9GA27iOoVAMO5WMYl/kRS7hD0Tur2oOIcSkOyQryBLbs9M2qDxJf850W9CnZxhh3UUwcz1UdqmLLFAk9a/yoTDm0Cxjr4WvCkk5f46WrnfdYqbzpWJCIDr/UQ4lWtxMkP0ngsbG6ocPwZsHgbMNkhB66QcJwcC0C8h9yoElg7lYQi0WWu5oGfBtnym72n9lPVlhK9/avmL4dOUtvhikK0HIL3QrrpLzl3npV/BKzhSmHSAyWWGmZqMOj9Q11B4peSX6rFKr+5+OWEFYQ3a/fQNA1RFLeoo49BwOeuXHCLnQNO68IVjyHET+mWSwcifYv78Qrq3fLLMZm+SZos+WmzzqjT+jV50MIPg7uYfNB1Rm4UzV4/yGAvpNQjgGbrtR+WPoVN8sqJHvqNSaERVBZMni5dh/OIivej8jDT+q0MjHVk8OvbUzh82oXdMLUxDVZvsHk7/sx5kUuoFaVcJpfQ/lqUJye+6F8UptR4qjwc8lmoWa2ar42ffwftiF8Inu2eGo
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(4143699003)(6133799003)(261009223027099003)(3023799007)(38070700021)(22082099003)(18002099003)(56012099006)(261028144727099003)(261102123227099003)(261021121427099003)(261022075727099003)(261026121527099003)(261022105027099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?eUhITklEMVZscHZ2SFdHL0ltbXNUSjRiN25HSytudW5nRnk2VlRqeWVMZlVv?=
 =?utf-8?B?Y2xmMzRXdnc2aEtSbG03RGV5Ty96Yk01VmI4MzBHOWZ0R2xsRzRVcnRpbEZa?=
 =?utf-8?B?QTFWa3gyb2cya1VUeUxzQ3BRcGhkUzFaS1grbEpJOEo0R3A5cC8vdGlxQUtS?=
 =?utf-8?B?NjB6aEgzck5kbmt2N0U1SlNjZlBIb093NmRDYlEwRDV6Y2o1S2hhaFBRSmhX?=
 =?utf-8?B?STNVeVAvVzVLZnpZei8wYmJYUk4yVk04V1BYN21oY29YRTFaa2FBcUFyUWkx?=
 =?utf-8?B?clRkQnNmK1Y2dkpJamk5dkZSQ1ErLzdaZUVOb0xrWSttYTAyMTN1TDBTMWF3?=
 =?utf-8?B?c2x0aHdMbGx6R1pNa0VmSXJUZ2E2dDJXUjl4S0oxN3B3a21DT1pwYkI1ZnEv?=
 =?utf-8?B?bHVOa3dhb3BCQVFLSGtNLzBEYlp5OU5kVS9WVDRiQmtJRWU5RWNPeVhuQjg4?=
 =?utf-8?B?UjdZVHhVUnl0QkdQZFJPNzRoNmdGL1lyaHgxWFR1UnNYOHVlZUtPUVoxR3lm?=
 =?utf-8?B?dWF4VjJ2bEhhdlhLNXhUM1VhaWhkUVdlSDRCTktmUHR3dGw5T3lnZWwySFdr?=
 =?utf-8?B?d0d6cFpKT2RCN25wUmQ5di9uUUZvYkV1VFRzS1JPekFaN1dKbzhHSGU5NDRD?=
 =?utf-8?B?MnVMUmJZb1hJTkkrMzVSb1J0ZXA2L2RRZXNmYmRKcVpEaXBNaVpoS21uSGZM?=
 =?utf-8?B?U3lybVlMVnRSbzR4Z0pKd2Jub25TZXhCUnRpbVJScjRuM3NXLzhUZHAwYVRM?=
 =?utf-8?B?c2t5TTZkR1VjZUMzU0ZwK3I2YTY5WjdQc2E4OWR3eGl2bnJUSlNJd0kwVzBE?=
 =?utf-8?B?Vi9NQkQzN05jOWZzYVlxVzJYT2w2djYydzl2dEQ3Z3dmYkg4dElHVXlGMk5v?=
 =?utf-8?B?UDd4QmlYQ2dVZy9NK2J5K2I1bmlvbHJJNGRoYVIrdS9IeWRVNktZMENPd1lx?=
 =?utf-8?B?RGo5WjVzbDQ2bWJKaTk4TjVyNXUrTW9XdWRETkdyTVgvOVRUM3JrRjl5VEE5?=
 =?utf-8?B?YTFjbUJ5TjFWQmRjTnF4amhNUEpaVWN3cUxRTm1lSS80KzQrZFViZ3lRUDZs?=
 =?utf-8?B?Ulc3TXNlSDZyY1M0ejhyeE5KaGpMSzRDT05EL1FXZ2ZXRXIxZ0tmS3RCSUl2?=
 =?utf-8?B?RkVyNWZBTjBNbGN1MkJocXFWazFjdld6TDhEQUk5SnBOV3BJb3AxMThyS2Y3?=
 =?utf-8?B?SHJFYnBpRUZaWFI3MXR2Sy80aXFnamt3MWNqdEMzQnRuQTlmRlltbDRtYTlJ?=
 =?utf-8?B?Zjlzdm1zaUVZaXFBNDlHT3B0ZlRta1BQbWpJSmt5ODk5K3pST05JU1FwZFRq?=
 =?utf-8?B?L3NHNEpxOVFhZDYzUEcrWXFHWFZJS1ZYUVNaMUZLaWswaUszNTEzbTZlSWFQ?=
 =?utf-8?B?RWwzaGJGRm16VWcrbDRVMmVNVTVxNUxVVDBmc0Q2WXNkK01VNlF0RExlOFJG?=
 =?utf-8?B?eGhaN3NFcmRrTnNIa2lOYnpFUXZjMnIrSFlBZk1JdWN6dnkzTTl5K0tOajVV?=
 =?utf-8?B?K0YxM3k3SkUrY1lFakdITkE2WFQvMXhiTU1ISjlRM2FpR3VCN1JvUVFyL2Ji?=
 =?utf-8?B?VW9CQndvbS9ER3FPVFlIWGg3V2t2eC94VXdHRVJjcFZUV1R6VVdMRGRkV3Z0?=
 =?utf-8?B?Q3pqbW9FY2dVOGdvYmtoZDc0UzNucU9RK1E2b3BINXB4ZFVaR0w3dXc5SlNE?=
 =?utf-8?B?V2JVb1ZIbXN3Y1RnRkxVRmtCTzhxSjBpUUtWRG9GRTJ6ek9PbnFjTmhVNW9G?=
 =?utf-8?B?VUFQeXVYbW5ETUtOTTJYRHJqY3JFYjNpRlI1Wm5jQko1a2ZjOWZlOWxWNVVn?=
 =?utf-8?B?U3dXZHpOOXNaZVZwU1U0U3l0YzZMOWZjMVRDZ3pON2J4QWlISjZCSGZoL3Bo?=
 =?utf-8?B?OENUV05nb2M3OFBTMmhaS2hUTTBsY1pVOVB6MVVaNjBoTHRQbEJXRnlpUTNr?=
 =?utf-8?B?RThLTmprWnFpN08rR09ETlNidjhXTFB2THAwbkhYa3MwYlYzQ3JHdlRrdmxY?=
 =?utf-8?B?SXEwTlN4MHlLdkJkK1Fjc0dtRVhBK3lLYm5HT3crL0p2MXJ4clVaY2daNkYx?=
 =?utf-8?B?eHBTUFJIVDFIYUxPK2YvdDZ3bGZOeEFYVDB5VjhsQ29ieWUrUmtIYTVZR285?=
 =?utf-8?B?UFZLcXcvNXBTK3FRQTlEOTdjczA0UWd0TW9FWkFNOFVIa094MHZUUDgwakVD?=
 =?utf-8?B?TEdyMXFtWnk5ZnN4WVRvd2RkTW04a09GVkJGeGNlVlVOMWc1Y0xUa3VrRTVq?=
 =?utf-8?B?YVdvMVZmS2E4enloMTQrKzdwNTRxVmw0dXUrdEhpd0pHZlRuazBIOU1UK2tp?=
 =?utf-8?B?NmlFeEZsY3BiMXNJTDRDSE0wWlNxQmRuZkJzTCtUbXp5MDhwNzhkV0Z2dHFo?=
 =?utf-8?Q?GAPKOWUC3Yg9epQs=3D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-Network-Message-Id: 1cdde122-1ea4-42fc-fba0-08df5d10a47b
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 14:10:16.9783 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: zryKxhXQ/TshAxNJqygbsfkkYFIJJrrSTvRvRrtq/tmgc7kY3CsQSOQEM1ijE2EqD2ogNy7LSZEzgRE0+5+zZJn3ddujngH/Bxf0OgNDvwI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJXPR01MB0856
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

T24gRnJpLCBEZWMgMTgsIDIwMjYgYXQgMDM6MDU6MDhQTSArMDEwMCwgTmVpbCBBcm1zdHJvbmcg
PG5laWwuYXJtc3Ryb25nQGxpbmFyby5vcmc+IHdyb3RlOg0KPiBPbiAxMi8xOC8yNiAxMjoyOSwg
Sm9zaHVhIFllb25nIHdyb3RlOg0KPiA+IEhpIE5laWwNCj4gPiANCj4gPiBPbiBGcmksIERlYyAx
OCwgMjAyNiBhdCAxMDowMTo0N0FNICswMTAwLCBuZWlsLmFybXN0cm9uZ0BsaW5hcm8ub3JnIDxu
ZWlsLmFybXN0cm9uZ0BsaW5hcm8ub3JnPiB3cm90ZToNCj4gPj4gT24gMTIvMTcvMjYgMTk6NTIs
IEpvc2h1YSBZZW9uZyB3cm90ZToNCj4gPj4+IExldCBhIGJvYXJkIHNlZSBhbmQgY2hhbmdlIHRo
ZSBsb2dpY2FsIHVuaXQgbGF5b3V0IG9mIGl0cyBVRlMgZGV2aWNlDQo+ID4+PiBmcm9tIFUtQm9v
dDoNCj4gPj4+DQo+ID4+PiAtIFBhdGNoIDEgYWRkcyBkZXNjcmlwdG9yIHdyaXRlcywgYW5kIHJl
YWRzIHRoZSBnZW9tZXRyeSBkZXNjcmlwdG9yIGF0DQo+ID4+PiAgICAgcHJvYmUgZm9yIHRoZSBu
dW1iZXIgb2YgbG9naWNhbCB1bml0cyBhbmQgdGhlIHJhdyBjYXBhY2l0eS4NCj4gPj4+IC0gUGF0
Y2ggMiBhZGRzIGxpc3RpbmcsIGNyZWF0aW9uIGFuZCByZW1vdmFsIG9mIGxvZ2ljYWwgdW5pdHMs
IGJ5DQo+ID4+PiAgICAgcmVhZGluZyBhbmQgd3JpdGluZyBjb25maWd1cmF0aW9uIGRlc2NyaXB0
b3IgMC4NCj4gPj4+DQo+ID4+PiBQcm9iZSBub3cgYWxzbyByZWFkcyB0aGUgZ2VvbWV0cnkgZGVz
Y3JpcHRvciwgYW5kIGEgZGV2aWNlIG9uIHdoaWNoDQo+ID4+PiB0aGF0IGZhaWxzIG5vIGxvbmdl
ciBwcm9iZXMuDQo+ID4+Pg0KPiA+Pj4gRGVwZW5kcyBvbiAic2NzaTogdWZzOiBTZXJ2aWNlIGN5
Y2xpYyB0YXNrcywgYW5kIHR3byBjYWNoZSBmaXhlcyIsDQo+ID4+PiB3aG9zZSBwYXRjaCAzIG1h
a2VzIFdSSVRFIERFU0NSSVBUT1Igd29yayBvbiBob3N0cyB3aXRob3V0IGNvaGVyZW50DQo+ID4+
PiBETUEuIFRoZSB1ZnMgc3ViY29tbWFuZHMgdGhhdCBjYWxsIHRoZXNlIGZ1bmN0aW9ucyBhcmUg
aW4gInVmczogUlBNQiwNCj4gPj4+IHdyaXRlIHByb3RlY3Rpb24gYW5kIHRoZSB1ZnMgc3ViY29t
bWFuZHMiLg0KPiA+Pg0KPiA+PiBXaHkgbm90IGFkZCB0aGU6DQo+ID4+ICAgICB1ZnMgbGlzdCAg
ICAgICAgICAgICAgICAgICBzaG93IHRoZSBsb2dpY2FsIHVuaXRzIGFuZCBSUE1CIHJlZ2lvbnMN
Cj4gPj4gICAgIHVmcyBjcmVhdGUgLyByZW1vdmUgICAgICAgIGNvbmZpZ3VyZSBhIGxvZ2ljYWwg
dW5pdA0KPiA+PiBzdWJjb21tYW5kcyBpbiB0aGlzIHBhdGNoc2V0ID8NCj4gPj4NCj4gPj4gTmVp
bA0KPiA+Pg0KPiA+IA0KPiA+IEkgc3BsaXQgdGhlIFVGUyBlbmhhbmNlbWVudCBpbnRvIDMgcGFy
dHMuIFRoZSBycG1iIGxpc3RpbmcgZmVhdHVyZSBpcyBpbiB0aGUNCj4gPiAzcmQgc2VyaWVzIGxp
c3RlZCBiZWxvdy4gV2FzIGhvcGluZyB0aGF0IHNtYWxsZXIgcGF0Y2ggc2VyaWVzIGNhbg0KPiA+
IGVhc2UgdGhlIHJldmlldyBhbmQgdXBzdHJlYW1pbmcgcHJvY2Vzcy4NCj4NCj4gSSB1bmRlcnN0
b29kLCBidXQgaXQncyBzaW1wbGVyIHRvIGFkZCB0aGUgdXNlcnMgb2YgdGhlIGFkZGVkIGZ1bmN0
aW9ucyBmb3INCj4gZWFjaCBwYXRjaHNldCwgc28gaXQncyBpbmNyZW1lbnRhbCBhbmQgZG9lc24n
dCByZXF1aXJlIGFsbCB0aGUgcGF0Y2hzZXRzDQo+IGFwcGxpZWQgdG8gaGF2ZSB0aGUgZnVuY3Rp
b25zIHVzZWQsIGluIG9yZGVyIHRvIGF2b2lkIGhhdmluZyBkZWFkIGNvZGUuDQo+DQo+IEFuZCBo
YXZpbmcgdGhlIGNvZGUgdXNpbmcgdGhlIGZ1bmN0aW9ucyBtYWtlcyByZXZpZXcgZWFzaWVyLg0K
Pg0KPiBOZWlsDQoNClVuZGVyc3RhbmQuIExldCBtZSByZXdvcmsgYW5kIHRha2luZyBzb21lIG9m
IHRoZSBmdW5jdGlvbnMgaW4gdGhlIA0KM3JkIHNlcmllcyBhbmQgcHV0IHRoZW0gaW4gdGhpcyBw
YXRjaCBzZXJpZXMgaW5zdGVhZC4NCg0KVGhhbmtzDQpKb3NodWENCg0KPg0KPiA+IA0KPiA+IGh0
dHBzOi8vcGF0Y2h3b3JrLm96bGFicy5vcmcvcHJvamVjdC91Ym9vdC9saXN0Lz9zZXJpZXM9NTQx
MDc4DQo+ID4gaHR0cHM6Ly9wYXRjaHdvcmsub3psYWJzLm9yZy9wcm9qZWN0L3Vib290L2xpc3Qv
P3Nlcmllcz01NDEwNzkNCj4gPiBodHRwczovL3BhdGNod29yay5vemxhYnMub3JnL3Byb2plY3Qv
dWJvb3QvbGlzdC8/c2VyaWVzPTU0MTA4MQ0KPiA+IA0KPiA+IA0KPiA+Pj4NCj4gPj4+IEpvc2h1
YSBZZW9uZyAoMik6DQo+ID4+PiAgICAgdWZzOiBBZGQgZGVzY3JpcHRvciB3cml0ZXMgYW5kIHJl
YWQgdGhlIGdlb21ldHJ5IGRlc2NyaXB0b3INCj4gPj4+ICAgICB1ZnM6IEFkZCBsb2dpY2FsIHVu
aXQgbGlzdGluZywgY3JlYXRpb24gYW5kIHJlbW92YWwNCj4gPj4+DQo+ID4+PiAgICBkcml2ZXJz
L3Vmcy91ZnMtdWNsYXNzLmMgfCAyNzIgKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysr
KysrKysrDQo+ID4+PiAgICBkcml2ZXJzL3Vmcy91ZnMuaCAgICAgICAgfCAgNzAgKysrKysrKysr
Kw0KPiA+Pj4gICAgaW5jbHVkZS91ZnMuaCAgICAgICAgICAgIHwgIDM3ICsrKysrKw0KPiA+Pj4g
ICAgMyBmaWxlcyBjaGFuZ2VkLCAzNzkgaW5zZXJ0aW9ucygrKQ0KPiA+Pj4NCg==
