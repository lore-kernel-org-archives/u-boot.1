Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24CFC606A339
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 03:31:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=QiqHVftf
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B46D780993;
	Wed, 23 Dec 2026 03:31:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kww--zbis5YR; Wed, 23 Dec 2026 03:31:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6A7A38082A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797996706;
	b=jrqrqS5HWsrsot6mcZ2rmpj/deSNbVIzEjb4We6Fq/QOHItjkni0/9RCGbQb1go480fS
	 stLjOFeDOIKIjiwHY/b1UWPWpLNek4rp90C/rNeBKkYCOWXJU/VFevieDLOp5nvC1PJzH
	 AWfvChNXqErtHWQyPQGfxi3PKQrqVXnwSkW4nUCQnYSjkjUPA3+teukTriLyw5RmIhcbV
	 lWDYOGff5rRzIuoWJjcBGVWaDtTdaoBxINHXXAsTCqCPDRBtI9YX0zIzY8d9DMyWze8v2
	 pK3qHZq9FcTsDOqnyekR1vkyBJjXoj3NRN2mJ4gd8vkTVDOza9OsveoEPHz3X8LN6Hw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797996706;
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
	bh=3mjYYMDWyx3mBgdvAalQl0Z+H9Yi7nAbCxeZ9lu8tLg=;
	b=nQ4lbqJaXX0Ik5zxGwzf8DjtwThUXbWsNdgoIruPbKKfIMtcT9qX2/dyQ6hjKYTC7Dd5
	 R7m5rucFB3e/tYBVVgrUrsZw+eKjB3YZNCqnlCP31oEUvZmUaWPZua8tz5U0qFh2vNu5r
	 LfqwdLzA4nojGYRH2/3pBdn2GB9/8Ww/49K1nIQNCK8qIc4FwE6FniRGNhADFjUtCfcLY
	 Xv2FIK5Sas9VNDQi06rSoPjntc+VhKZuvC1jSEEudqoiui/fY8UYu6QHcHzODlaevk1so
	 0fcDXRe2SZowi8j1tJOxoidKkIb1ysd3wNPnJiD/XKLbKDNZNgvD2c7dm7Ncso4Ngxg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797996706;
	bh=3mjYYMDWyx3mBgdvAalQl0Z+H9Yi7nAbCxeZ9lu8tLg=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=QiqHVftfzUZIjTpECFGlvc3W9X2R2NQ64qIWbTXhgY1laklySCYALK55X1t8hYn1N
	 v8Bdq5yh4uqZ2tIbX73npg+zOtJ3MHSZfayxLxn8vppHqd7IbNVxLsSawb1tSb1azy
	 HXy1VY91mdEN9vpwjVknIaQijKOx4U6LLTg8vrKqGVHcoD0kHioueSNgZZVeUO2amy
	 H7skIQEEEGaifXWXafRG3d2eC6CRRSYGTi6kQMya93kzEHAr2bEUraNv+xdtPp5UaA
	 FgVkluL9xTsXv9a2m8eP2Q4fY7jX2qGrnnPvERFN9fLyip9xSUeokVQvZmaufUxBAF
	 /d2Z2WV2QBmZQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6A7A38082A;
	Wed, 23 Dec 2026 03:31:46 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 79909352
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 03:31:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6AAD4406BA
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 03:31:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id f4qm0EOt2udo for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 03:31:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1CF0640689
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2406:e500:4420:2::700"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2406:e500:4420:2::700;
 helo=chn02-sh0-obe.outbound.protection.partner.outlook.cn;
 envelope-from=joshua.yeong@starfivetech.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=starfivetech.com
Received: from CHN02-SH0-obe.outbound.protection.partner.outlook.cn
 (mail-sh0chn02on20700.outbound.protection.partner.outlook.cn
 [IPv6:2406:e500:4420:2::700])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1CF0640689
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 03:31:34 +0000 (UTC)
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0567.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Wed, 23 Dec
 2026 03:31:24 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%6])
 with mapi id 15.21.0731.010; Wed, 23 Dec 2026 03:31:23 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: Tom Rini <trini@konsulko.com>
CC: "u-boot@lists.u-boot-project.org" <u-boot@lists.u-boot-project.org>,
 "quentin.schulz@cherry.de" <quentin.schulz@cherry.de>
Subject: Re: [PATCH] dm: read: Return u32 from dev_read_u32_default()
Thread-Topic: [PATCH] dm: read: Return u32 from dev_read_u32_default()
Thread-Index: AQHdh7juP1EX9A20DkWgDsYFGNlURLdpmf4AgAByuoA=
Date: Wed, 23 Dec 2026 03:31:23 +0000
Message-ID: <8124dfc8-1f07-40fb-895a-61ea134fdb59@starfivetech.com>
References: <20261209084007.3181029-1-joshua.yeong@starfivetech.com>
 <20261222204046.GA876152@bill-the-cat>
In-Reply-To: <20261222204046.GA876152@bill-the-cat>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BJXPR01MB0535:EE_|BJXPR01MB0567:EE_
x-ms-office365-filtering-correlation-id: 04949324-2264-40b8-434a-08df60a53836
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|56012099006|4143699003|6133799003|18002099003|22082099003|261028144727099003|261026140227099003|261009223027099003|261026121527099003|261021121427099003|261102123227099003|261022105027099003|10067099003|38070700021|261021123027099003;
x-microsoft-antispam-message-info: OOLVTDLJyxcxJ301cm9Ka4/bxmtYi6/fJFQJAgSALjk9+e3wDg9O3XFTeBlkkKiHYBfQz0tqqQPdYewdVjkGDgWVvFdObjMCB5zEPhQx0taOd/nJmPo/rMcQTBDXvko4jVpWpeRb1srAyZn3Qx6syj+DpSmUV8cHwodM8N/DaunXD4VskoVam7asy1G1W39yvGjTKVuKS9qYDPc45PBBmKj1Ly9PENOvkwcQM8oI+gDNz7ptdkcTs8eeeI2OhyLYvuY6StyJDHbZc1kvIQ1G+zQcGoUT6edlmBBRfRpkvc2Q/s35iVgKYiqRm/ObfQxIB8QB0uR8I0p3UymJ1BhgjC23JuQwiKton1pi5JtKf59ilKKhqEiyhwc19pCatM/Vx8TjTJHtxlZxUmBGQ38a8uUBmnvYlb/gkyZHoRRBq68t0ATNr8R8GY4X2/TpiCaZ2ioOlKx2ccdws3RweHjS6DaoqYe3ihA7C34B0cb0Su5UQ5lEdOl7jCzzIrAEsjrQFR/wVfXrTs/j4y2niqjmLm9+AFj8w5dfo6/47RYE6X0CCqm6CXwjLenu+M0ClQ1C
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(56012099006)(4143699003)(6133799003)(18002099003)(22082099003)(261028144727099003)(261026140227099003)(261009223027099003)(261026121527099003)(261021121427099003)(261102123227099003)(261022105027099003)(10067099003)(38070700021)(261021123027099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?RWlkNE8yK1FVS20rVG14ditzVmtFK2xybEtLUHNZanNKaWdWSlNrdjczeWRr?=
 =?utf-8?B?dDhqdHRzYlFzN3VKRnByZVEwOVpkbUFNRXVpTzlnRkR6NVRqdy9YNVpmT2pS?=
 =?utf-8?B?cmNuNE9lVFMzdURvQlJPZy9SZkdkc0V6OXRWOVMxcDZqRmtUV1BsL0pkMzNT?=
 =?utf-8?B?QTM0TU5zSy85UjkyS2M0U2M3eVczeDhjcHRQWXRHeFJSZ0pneXN6SE1FbmZz?=
 =?utf-8?B?ekEzTmVMbkVPNm90MUZVenlvQ0FCdVl1OGZ5SS96SzlGeDJQSFp3MCszd1FF?=
 =?utf-8?B?WVFTTkw5VWg4OHJNY1pLd0NCaU1GU2pXM2h3YnpwQ25KSWJ1cFhEd2YwdWY0?=
 =?utf-8?B?ZFBOVmZXUTlMQkJKSE9wOTdJR1BpV3Q5cnRpT0hKNWQveVByNEZad0tXUDN4?=
 =?utf-8?B?OGFPeEFhTEhnZG5VRFI0NktsQytVMEhOOXY2UnR2YTFZQjhiR2paVWYxOEZC?=
 =?utf-8?B?R05zcVo2bGZ4UFdicGtvaEdxUmF0T1p6U3c3aHo5eXFCeDNtSmEyOW0vVHNy?=
 =?utf-8?B?NHF2RDhQc0RuMExqdm16d2pqWmFCNW1ndGMvRmV2c1VZOTBiSnluUVk3MWx0?=
 =?utf-8?B?RFY3UkdNVkxPVmM1QkEzTTZ3UFRoL3JJMFlENmhUSHc0bUVDM2MxUDBsZE5T?=
 =?utf-8?B?b0YwQVZQUG5YZ2pnNnpaeE4yanp2cWNsQTZwbTNrMmZuRXd5UUN5SnZiQ3Mx?=
 =?utf-8?B?SkVobHZjUUNpUjc3QUdRQ0djNHpuSlUxM0dwc3NIMHhUU0tlZnRVelQwcU15?=
 =?utf-8?B?ekp3SThlSGx3TzlXNTdESjk2SU5wN2g2L1dyRGVQQlhCd3NZV3VNZEtkMmpo?=
 =?utf-8?B?M3pZN24vWWxWNmd5QmlmaW8vNzVWaDRkeTB3cTlrNG1JcElwNXkxNU0zaC9l?=
 =?utf-8?B?YXFzRktna3BNYzNYOXJyeENGaHEyYnhqdm8zLzZGbFRWQVVXZWhoZFJLaW9C?=
 =?utf-8?B?NFBicFVld1FsemZySFVzWUZvVGJsTURqVjFPYnZncmY4M0dhbFk1TDZMWHl2?=
 =?utf-8?B?UmV4TXpkV2RWcjh2a1RrOVNxR3BNYVBNUGV3VDVrTWdjcDBQS0V0a3NieVFJ?=
 =?utf-8?B?N1Y5aERTWEgrS1JHd0plR0tPYjVhcmNnYWJSaWxEOWdHRE55dkt6WGdjNTQw?=
 =?utf-8?B?UXh3SFFpK0VHckh3NWxCWVBQWHBQT1ozcFRoZmNBeFVzUXZtUkg1ckt3SXV5?=
 =?utf-8?B?ZGloeEdGcklJRSthdGRmTDZoUzQ3UXpSSHV0QUMrdXZmVUl2WHRXQzhPYW9Z?=
 =?utf-8?B?S0U2WE96MUJnUXREZjJaUmhpeUkyelh4aE9MODVQQ3VlUzF6Zm9sMzRFMUFo?=
 =?utf-8?B?eUZRVnVLZWFuRGxDNFo1NzB3YnNaR1NESmpBMllnTWkrbWR2RFpLOElLVkdH?=
 =?utf-8?B?ZWVxWitRN2pzWldLWUZmcGxBT0tTY0Nod2ZxQzVWaUthQUhIQkJzaFRZR2tp?=
 =?utf-8?B?OEp6UGsxS1NCT2JsT1VIZXUxNVErQWVNLy94T1NkVW5iYzV6M2krRGhiOUgr?=
 =?utf-8?B?eldKNTM3TENlcWRzR1BnMUowK0txbmlIRjRlWjh2TmZhdm9KVS9ENU9KYjRz?=
 =?utf-8?B?SzdaTkRmenV5STdtR0NrZ2VVekVmQW9Hb0ZLTDNhSE1sMUZGZFIxVEdlYS9u?=
 =?utf-8?B?UTI3UFk3V3VRS3BBUE5vWVlpVzE1WlB4cHFQNW44QWRackNGZ3ZKSFZiYkQx?=
 =?utf-8?B?QkNiU0g3Sk9zOXJMMnRTOVM2ODAyZkxJRE0wZG1pc1BOTkZNOW5PaElRQUtS?=
 =?utf-8?B?ZVRZRWJNT2Nja2RuUkJjSkNOUmtxK3dwK2VxN3oyTlhCU2trRnNIM3RFSGor?=
 =?utf-8?B?dVdpQUhQZnRIMHRjZmRzSGczYkllK2IvNTc0aFVNUXVOcVJXMmdHR0g1VXc2?=
 =?utf-8?B?OHJhVkYvQy9qVDVYYnJQRTVrR2RmVTBRd3pQak5GTVNYSGxKREZ2dE1YNFJx?=
 =?utf-8?B?U2k2VDZRY3BvVEhKTWJkRGtrZVM3U3NpcGwvc1E2dzBpWnRXQnQ2VHN6dXFW?=
 =?utf-8?B?dk5mL29YUkg0aWRwTlRsY0lOMlF2bGg0VjdweVpKRlg2VUx5bXFiektxTC9t?=
 =?utf-8?B?SjF1Y09ReVFWTUZsV1VaRzRLajViUHZ6ZjhseERLajdRdmh2Y1lRRG0xUldx?=
 =?utf-8?B?NWdwVkxNT2tCeFdCemRPRWRlZWJpVlppbUFxSEtQWkxTdzlISmpGZXUvVTZl?=
 =?utf-8?B?VUd2NWh3TGNQbjllbkpySXdpS05OK2hjOHZZWHJLUEFtOUNyc0Z3Q0VSN0p0?=
 =?utf-8?B?WnpNbkVoU1VRNnVWRW9XQXlERjMxZ0tOZWM5cDRFU1JieEl3aUpRa2RXM0Zu?=
 =?utf-8?B?Q05iWkF4WEZiVlppVFdBRWVWSEVOQzd4UGJ5Z2NOMDFUdXpWdjJRdk4rS3Zy?=
 =?utf-8?Q?bhgqIa/Cw1Gdqdrg=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <CEF5928C6B379940A930DD06734D452B@CHNPR01.prod.partner.outlook.cn>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-Network-Message-Id: 04949324-2264-40b8-434a-08df60a53836
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 03:31:23.8772 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: sBhtvuEw8NMZKlRGwjQjSx1mtDrc35UwRtKwNVmLZ6L/L9fbfHgN26Vxy1j/gt34UPSWGc41CFJqrJ/ZkvL4yVbyjHWwZNOy4ggfC24hsIg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJXPR01MB0567
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMjMtRGVjLTIwMjYgNDo0MCBBTSwgVG9tIFJpbmkgd3JvdGU6DQo+IE9uIFdlZCwgRGVjIDA5
LCAyMDI2IGF0IDA0OjQwOjA3UE0gKzA4MDAsIEpvc2h1YSBZZW9uZyB3cm90ZToNCj4gDQo+PiBD
b21taXQgYjRiNjZlMmYyOThlICgiZG06IGNvcmU6IHVzZSB1MzIgaW5zdGVhZCBvZiBpbnQgZm9y
DQo+PiBkZXZfcmVhZF91MzJfZGVmYXVsdCIpIG1hZGUgdGhlIG91dC1vZi1saW5lIGRldl9yZWFk
X3UzMl9kZWZhdWx0KCkNCj4+IHJldHVybiB1MzIsIGJ1dCB0aGUgaW5saW5lIHZlcnNpb24gdXNl
ZCB3aGVuIERNX0RFVl9SRUFEX0lOTElORSBpcw0KPj4gZW5hYmxlZCwgd2hpY2ggaXMgdGhlIGRl
ZmF1bHQgd2l0aG91dCBPRl9MSVZFLCBzdGlsbCByZXR1cm5zIGludC4NCj4+DQo+PiBBIHByb3Bl
cnR5IGhvbGRpbmcgYSB2YWx1ZSB3aXRoIHRoZSB0b3AgYml0IHNldCB0aGVuIGNvbWVzIGJhY2sg
YXMgYQ0KPj4gbmVnYXRpdmUgaW50LCBzbyBhIGNhbGxlciB0aGF0IGNoZWNrcyB0aGUgcmVzdWx0
IGZvciBhbiBlcnJvciBzZWVzDQo+PiBvbmUgd2hlcmUgdGhlcmUgaXMgbm9uZSwgYW5kIGEgY2Fs
bGVyIHRoYXQgc3RvcmVzIGl0IGluIGEgNjQtYml0DQo+PiB0eXBlIGdldHMgaXQgc2lnbi1leHRl
bmRlZC4NCj4+DQo+PiBSZXR1cm4gdTMyIGhlcmUgdG9vLCBhcyBkZXZfcmVhZF9zMzJfZGVmYXVs
dCgpIGFscmVhZHkgZG9lcyBmb3IgczMyLg0KPj4NCj4+IEZpeGVzOiBmMTFjN2FiOTRkMmQgKCJk
bTogY29yZTogQWRkIGRldmljZS1iYXNlZCAncmVhZCcgZnVuY3Rpb25zIHRvIGFjY2VzcyBEVCIp
DQo+PiBGaXhlczogYjRiNjZlMmYyOThlICgiZG06IGNvcmU6IHVzZSB1MzIgaW5zdGVhZCBvZiBp
bnQgZm9yIGRldl9yZWFkX3UzMl9kZWZhdWx0IikNCj4+IFNpZ25lZC1vZmYtYnk6IEpvc2h1YSBZ
ZW9uZyA8am9zaHVhLnllb25nQHN0YXJmaXZldGVjaC5jb20+DQo+PiAtLS0NCj4+ICBpbmNsdWRl
L2RtL3JlYWQuaCB8IDIgKy0NCj4+ICAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEg
ZGVsZXRpb24oLSkNCj4gDQo+IFRoaXMgbGVhZHMgdG8gZmFpbHVyZSB0byBidWlsZCBvbiByOGE3
NzlnM19zcGFycm93aGF3aw0KPiANCg0KSSB0ZXN0ZWQgb24gcjhhNzc5ZzNfc3BhcnJvd2hhd2sg
YW5kIGZvdW5kIGVycm9yIG1lbnRpb25lZCBvbg0KZHJpdmVycy9wY2kvcGNpLXJjYXItZ2VuNC5j
LCB3aWxsIGJlIHNlbmRpbmcgYSBmaXggaW4gdjIgc2hvcnRseS4NCg0KVGhhbmtzDQo=
