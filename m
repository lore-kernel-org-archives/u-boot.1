Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1203E606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 02:12:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=mi3MSjum
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 66B5D40A6F;
	Wed, 23 Dec 2026 02:12:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oqbJDDT7z07e; Wed, 23 Dec 2026 02:12:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B97BB406E1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797991940;
	b=k38uDIdr6R9NgAcV3yjxVokQvPN5gY3ucsb9j8oEu3xlW63yH4D23+hfrR2DRliIzzfi
	 3Fwei/LJxd316+zGd3RlEKzg/VzLiZ1wifXm4POGKMRzJ+mJjgHG53xDZ2nMl8e/vQieX
	 W5HLM23txjy3/0oUARIJTUMDc2pqb1LftMvEh7AMMeZKN0a7T8As2vtJxXIICbq+cmbXZ
	 b96QK5CFnx1gBoMHIaAmniaY9k+kO6etygAt2Dldms7D2qzyoD/0LGPBy/RiD3rixzSmn
	 BigrMrAreibcWKFrsg1A8D4TPNTfDWgZsYaHKMN+F4JKKBRA6L0I5CRoJH/ZHPQ7Oqw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797991940;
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
	bh=V4ruD+uRHdEEs30rrR9nIO7jMol7wajC6TDk0fO6+n8=;
	b=B7Sa8SDbhcv10MJkSfxBQSLCXGrYAnUMfuRIUpTfBacl9GE+FgGV/L/figLbJsCGfN6c
	 6BJqpN9GKjymGa5VR7IkSMglJQr9470gZJopNL/Mxu0MrlWk1J3WtEy2vTECsdEDDIzem
	 4J1EsuFqZNsTnQVV+RQixCMDGNCJgs0TNF0vbjcmkwYsgFVC6XhGXxfYgD0Sk1b4IMohV
	 hvKLVr52JX5eV1sAXS9+ldu7m0J08xd+1pWLfH71FUpMeXvXSDkxZXyiwNGhkZDzUgL/r
	 UAVpByGhv1cZelxIZttuJyXrXbufFFgDe2n+iazWn/hWei4U9eJ37f2cKc6zZnT7sBA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797991940;
	bh=V4ruD+uRHdEEs30rrR9nIO7jMol7wajC6TDk0fO6+n8=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=mi3MSjum8F/5Jef7HVUcPpR8AIyvsAnPSbPvM3J+ice1YezeWrMmVrXtzQsyoY3Fo
	 WdhYcREd1XJZIMaImQnOIKAJAQpHbSVZfJdOYTpC+ouoPTGGbYpkh/INaVPtnIN/ar
	 qL+mLv1E/8SoErHlPxFfi+/ZGlpvIEgZXavRFRcNTG9/PKcilzMhAGRal/8qNnFoOX
	 BkfEHXnsctcW29GJiNt9cln2HgvnwXVmoHa6riDVN9U9UK0vyFvT2Zbzj8H0CCDbTe
	 IJBRpGYQuxV56M5P1l29NwA4CL61HhahQHDzFMS6Kjk20D1f6KUGipGruBmTAk2cIq
	 zkcghg09dbbrA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B97BB406E1;
	Wed, 23 Dec 2026 02:12:20 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 061353F0
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 02:12:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E61436070A
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 02:12:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8QL54nIx6E9G for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 02:12:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4DA8D606FD
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2406:e500:4420:2::71b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2406:e500:4420:2::71b;
 helo=chn02-sh0-obe.outbound.protection.partner.outlook.cn;
 envelope-from=joshua.yeong@starfivetech.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=starfivetech.com
Received: from CHN02-SH0-obe.outbound.protection.partner.outlook.cn
 (mail-sh0chn02on2071b.outbound.protection.partner.outlook.cn
 [IPv6:2406:e500:4420:2::71b])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4DA8D606FD
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 02:12:15 +0000 (UTC)
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0680.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1b::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Wed, 23 Dec
 2026 02:12:07 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%6])
 with mapi id 15.21.0731.010; Wed, 23 Dec 2026 02:12:07 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: Charles Perry <charles.perry@microchip.com>
CC: "u-boot@lists.u-boot-project.org" <u-boot@lists.u-boot-project.org>,
 "trini@konsulko.com" <trini@konsulko.com>, "leo.liang@sifive.com"
 <leo.liang@sifive.com>
Subject: Re: [PATCH 2/2] firmware: rpmi: Make the response timeout configurable
Thread-Topic: [PATCH 2/2] firmware: rpmi: Make the response timeout
 configurable
Thread-Index: AQHdkekDf8zK9RloD0GzqXvDQGsKMbdpxoKAgAAbsIA=
Date: Wed, 23 Dec 2026 02:12:07 +0000
Message-ID: <c3748613-f0f4-406a-b9aa-b0a11423cfd0@starfivetech.com>
References: <20261222074929.485294-1-joshua.yeong@starfivetech.com>
 <20261222074929.485294-3-joshua.yeong@starfivetech.com>
 <aysWvW96s2N1VGU7@MON-LT-C78453.mchp-main.com>
In-Reply-To: <aysWvW96s2N1VGU7@MON-LT-C78453.mchp-main.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BJXPR01MB0535:EE_|BJXPR01MB0680:EE_
x-ms-office365-filtering-correlation-id: f05ddedc-aa55-49ea-77d8-08df609a255b
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|366016|18002099003|22082099003|38070700021|10067099003|261102123227099003|56012099006|261026140227099003|261028144727099003|261026121527099003|261022105027099003|261009223027099003|261021121427099003|261021135927099003|4143699003;
x-microsoft-antispam-message-info: I0jPJjvGZR8dVpOT3VDtvEfbHOEGeL8N8AqXd4DKP51Ih1v1i97voEo7Ek8ryftUrtlszHRQpK1of6raE5EcVW41gseymUnBjNnEEM/OHaM3zW2KeN91qinp5wBOK++KQ6MytQsqefwlIt0ktiGxTQJePetsMQDW685HkmeEymY6gGDmlRETNfItPtxxtFcEMfv8AqfySuHyLfrXDEO48JzS3gRpEDU7x7InABGa6RNzxqLGufaJBhf41fJiSUZVlqNaTD6kUHvwl+8N0/iIfAzgEdjCaXaiuYfzeWBBSevybf4xZw/+B6c+FF/L8rZwCel2nyY1epxDqVQfZEY9yn1GMR0t0fnGmFbL+iXqzQwOtxf9grz2sb6fdjOhuc0RCXVH2hdIjGE7mBBOphFFZttDe/KGS63nrCb1t6YiPewENjvnWJe5M8y8q1vjBHQCELZv1JdqlL+xIuZQsygZ8PA6IDWOt+JYEOlcLCGBM0TnoLseLNMAXQHJSoWFZzexwCY29iaiZ1bggTtIcj17UEmcOzKcndj1CPcLA9IGyjEYIpR3zg72SmXhg0WaaXtG
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(18002099003)(22082099003)(38070700021)(10067099003)(261102123227099003)(56012099006)(261026140227099003)(261028144727099003)(261026121527099003)(261022105027099003)(261009223027099003)(261021121427099003)(261021135927099003)(4143699003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?RFh1ZkxDMDlKTFhUMlVpUTg3cjRDTjRRVzhpalVrRDhQdSt0WklsSUtNWVU4?=
 =?utf-8?B?eEZRTml4RkdiL1Fac0Myck5hUTIvSmVwdnpPVFpTekpRNHFybW9TK1YvaWlJ?=
 =?utf-8?B?eUpKdVFKdXZBL0I3aUZoVXBoNmJwRHU0L1dMN0NIeThVbWFVZ090Nm5TSUlP?=
 =?utf-8?B?L0JCbGJKOU1Wb28rai8zRVZFeG4xVWFkN3B6M3VkUk1MV0ZaYXNRSE5pcks4?=
 =?utf-8?B?cUFmeksvS3RoSEpyQm5vZG84WVppcmI5YVJrMHZPNis3dUFiYUVyTFhXYmlu?=
 =?utf-8?B?R2Q2aFhSRElMRXVwWVlqM0xNZGMzaUZDZWZnOEpGYU5Sa1o0RU5DVmMwdjdR?=
 =?utf-8?B?QmwrVU1XTk9pdnN4MlNDQ3JlaGVQY3lHL3JMWlY3MTA1VWNhK2tnZmhCWjdP?=
 =?utf-8?B?T2pSZnc2SWN2eG5TdGMxL2FqeHhlSTUvUTExSGcwdG5WRmViRVNxNlN3SXVl?=
 =?utf-8?B?cVF4RGZPdk1CNlVRRzhUMDFUQ25MT0pEa0poZS9jYzNadm5PaGJOVjdrNnpx?=
 =?utf-8?B?bnM0S2R4MjBzcDVUa0N5QllWbnNINk9HbFVFNVNIUHBQMDZWdy9HOHZ2WVFw?=
 =?utf-8?B?bXZLQVpoaDRzS3lyV0gyT3JTd2EvWlNBR0tTK1IwRmJVRTVoZlhYTzdOa2Vl?=
 =?utf-8?B?U1V2SkU3UXhQZTI1SHgwYm9Rb3ludC9yTVd4dmZZS1l1TkZxLzErZ2dxZU5V?=
 =?utf-8?B?U2pkK21tQThhN2tJMCsxUU40MXFRVjNkUGJYSnpHOElIYkMrTTZpbTBhcFhY?=
 =?utf-8?B?bkFBUFl5bkRubXJvU1laWEtTenJjQWxLb0ZldENrZUYvdGdBcUVYUG5lRXJH?=
 =?utf-8?B?OFZSVE1KOFZCc1N2Y244NkY4SUh6eHJrY3VHUmVUeGN6RXI0NWIxUHFrL0F3?=
 =?utf-8?B?V3lOMEFKMkJRMlo0cUcxdjhxVUlRQlBqbUhaRmhiMGhadnpKb2JaRkZFRXl0?=
 =?utf-8?B?N0h2N293azZQdEJJYWVUWnNqT0FRQ1JDMGxQdUF1ajgyeVJZa3NJeEpTUkQw?=
 =?utf-8?B?N3VlbldLY0YvTS9jeHJnSlVVcFl5M2J6TFpyZmU3RmtEWnQ5c1BtWXNhVnZk?=
 =?utf-8?B?RmNsUzYyNE5CaHdjd0pwTmg5Wk1uNDFycjZvYUxzZVJXaTE0Y3lIN3RTVi9T?=
 =?utf-8?B?QjFqbGQwbGxicUhsY0tYNzVJa0NiV1htMUNRZXdPNi9UQy9GRTVScU5HaU9T?=
 =?utf-8?B?QXVkMm9PcExuSWpqbkNnMk5XN05XTnlyTXJiNTZtS0doQjRHTHk3elVML0Rm?=
 =?utf-8?B?eDliZlAweURtZTdObVNBbjF3QlEvdGlEUDk3dnFQS1NKU0VXR0pyb3BLYjEw?=
 =?utf-8?B?MFFQaGdHUGh5Zm9SYS9XL0lsZEdCRVB0NDRUM3dmSVBRTUp6YStCUWdlNDVl?=
 =?utf-8?B?S1JkZVRJc2NDMXA4ZzhyU2dEZUxnOHExSm95YmdscStDdFFuVm83Sk5yVW0r?=
 =?utf-8?B?L3FLSWxmdStjZm9DVWlWNDdIS1N2c0RnQXNCdWdabmJrNTNrVjJKOHVyQnpC?=
 =?utf-8?B?WXo2c2R6RkUvUWU1MDhOT1FuS1JySUdLU2FONExOclNKWC9rU3dFYVNPT0o3?=
 =?utf-8?B?S2kzR2s0MWdYanJLRE1zT3hzNkp0SW5tYnd6TmFqYkZLVzFKekdtcHJLYk5o?=
 =?utf-8?B?NzQ5WUtwYy9vby8wY1o4M0RibmtJeGRwZ1YzaDlmVHI2VW51UTJrMVBwSnZn?=
 =?utf-8?B?SmhuMmZnSytobWx0S21yelpmTXhMWXM4RG5FdzQ3VTFtU21HdDFqc29Od0Vo?=
 =?utf-8?B?bDFiK3ZvdTU2OTRtYnhEWHF3Q3cxbkFsS0VQSHhCTHN2cldnUHlrN3VRTU1v?=
 =?utf-8?B?bE5MZ3RnTFNtdlFSTUsxbFBTeWo2RTRZMzhTam02V01NL2JiendiSFJkaTI5?=
 =?utf-8?B?N2FBTnB1NksxK2hoeVhVUkZnWkVxRUZSNVRXbFh0dEhaVXpDMFRKSUJySFVv?=
 =?utf-8?B?cEt5OVNwems0aGkzeURlNkRZRGgyY0YrUVR1a3Bla3FWR083ZHBITU5qWXg0?=
 =?utf-8?B?ZzEweUdxU3RGbW9XNTZLYjBlK1R6T2RsdFpzMjAzQkdhdE9Nb09WV2JMUEJS?=
 =?utf-8?B?ZjFUOWJZMVlEN2hEejJSOXZsdUI1NjRGakE5MGYyMDg1MlV1UkJYek5GTlg2?=
 =?utf-8?B?enYxRkZ6T1d3T0ZsSytqQm1seGFGaXB0NUlqSjVuWmVFbFhkN2dBOUUvRkt4?=
 =?utf-8?B?Q0tVRmZuMkExNlhEdWl1RjF1UzJNR3hPTzQyTm5YZEVxNENNblV2R0dqWTE5?=
 =?utf-8?B?aXhsNy9zd0NEMzE5MC9zL1lucVltbmcvSXdBcEJ4cTVkQXZZQk9xS1Azc01B?=
 =?utf-8?B?SjlWKzRSN201eWtRYlFZK1NnSnV4V2Zydzlud3ltVVZLNWMzZHpQZz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <393E433CF0176941BD6FEE88932BCE2B@CHNPR01.prod.partner.outlook.cn>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-Network-Message-Id: f05ddedc-aa55-49ea-77d8-08df609a255b
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 02:12:07.7813 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 9Xcn4iGn/vXBXmV2q5A/aIfvKx7ENh+S8IoWxX5xanLD0UyE+W7T3X3tO54VDdf/VtQA9rdOSI9yH8q4yyLR/KRUZCqpgm1a1uvKtHgQcok=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJXPR01MB0680
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMjMtRGVjLTIwMjYgODozMyBBTSwgQ2hhcmxlcyBQZXJyeSB3cm90ZToNCj4gT24gVHVlLCBE
ZWMgMjIsIDIwMjYgYXQgMDM6NDk6MjhQTSArMDgwMCwgSm9zaHVhIFllb25nIHdyb3RlOg0KPj4g
VGhlIHNoYXJlZCBtZW1vcnkgdHJhbnNwb3J0IGdpdmVzIHVwIG9uIGEgcmVzcG9uc2UgYWZ0ZXIg
MjAgbXMsIHdoaWNoIGlzDQo+PiB0b28gc2hvcnQgd2hlbiB0aGUgY29tbXVuaWNhdGlvbiB3aXRo
IHRoZSBQdUMgaXMgc2xvdy4NCj4+DQo+PiBBZGQgYSBLY29uZmlnIG9wdGlvbiBmb3IgdGhlIHRp
bWVvdXQuIFRoZSBkZWZhdWx0IHN0YXlzIGF0IDIwIG1zLg0KPiANCj4gSG93IGRvZXMgT3BlblNC
SSBzb2x2ZXMgdGhpcyBpc3N1ZT8gT3IgaG93IGRvIHlvdSBzb2x2ZSB0aGlzIHByb2JsZW0gaW4N
Cj4gT3BlblNCST8NCj4gDQo+IEZyb20gd2hhdCBJIHVuZGVyc3RhbmQgT3BlblNCSSBoYXJkY29k
ZXMgMjBtcyBbMV0gYW5kIHRoZXJlJ3Mgbm8gd2F5IHRvDQo+IGNvbmZpZ3VyZSBpdCBvdGhlciB0
aGFuIHBhdGNoaW5nIHRoZSBjb2RlLg0KPiANCj4gWzFdOiBodHRwczovL2VsaXhpci5ib290bGlu
LmNvbS9vcGVuc2JpL3YxLjkvc291cmNlL2luY2x1ZGUvc2JpX3V0aWxzL21haWxib3gvcnBtaV9t
c2dwcm90LmgjTDg3DQo+IA0KDQpIaSBDaGFybGVzLA0KDQpJIHdpbGwgYmUgc3VibWl0dGluZyBj
aGFuZ2VzIHRvIE9wZW5TQkkgYXMgd2VsbC4NCg0KVGhhbmtzDQpKb3NodWENCg==
