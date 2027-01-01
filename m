Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F4027606A31F
	for <u-boot@archiver.kernel.org>; Fri,  1 Jan 2027 09:01:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=FeZjfZJU;
	dkim=pass (2048-bit key, unprotected) header.d=in.bosch.com header.i=@in.bosch.com header.a=rsa-sha256 header.s=selector2 header.b=R3UzSbIH
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6E0D1407C2;
	Fri,  1 Jan 2027 09:01:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ah33RCWEvmnJ; Fri,  1 Jan 2027 09:01:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 4D3484074A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798794074;
	b=qX6tH1sLeQRTsRzQfJQie0Okfw4oRJVc/DabP8eNJL5tK5BYylXL5lNuTjKsgyBzEaoQ
	 z9QnuUQ3HxmvkSgP+TnjeDrsjTU+vCnhpHP2HxUGjtR3Un/8BxkInN/mKNfJiIDR7aABR
	 O4316VpyxWXvIdtPPFXqXHNpTyphCxHB6hfL15RtsLDpas5gjUCUkTP9PhLXL1OKna44v
	 IXdnhX5a4WLw4F/EamseJt+DDKie8wGAEqhZCni1cs8+iGyz8Orbb0jV5qHbRsLz8qWPh
	 RIkWezOm5XvtsJtWbN8YKMZTxxOLAJOBVwK9VxVsw38VFhmRhW3DwLHOPU7g3DX7g9Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798794074;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-Mentions:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-traffictypediagnostic:x-ms-publictraffictype:
	 client-request-id:request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:MIME-Version:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=JnDoFel3qelOVdSMzQ75twpRpQIRY+y4EPwXAdNthLs=;
	b=TiIZS0H2yUib8hnDC32Odd7zw7IefnSjEl6HBVO301W0COgkR3CgkxwB1hQCDMSs15JT
	 93LswcLgxmNsHZgfawlxMKcu/RXRYPDo0Evbdoi2plb3OG1GCrYBdJJsrGBfIXHjkHSJR
	 ufvGRTAD2qMqxuZO454jtxUEKplve4pcoQc2FpsdiPt+r5LmrA9xn7JN4Hpb4O3s7dBmO
	 gHSci6if7nd+hCZjNOmzwLbDMaE7I4T4LIaM9C10GWHhIvbQJeHe7tAwmL3jj7p+qVw1h
	 CA8ssm8fQbGDP1LSTigkoDFENeNg7k7bRm0zd5NDiZIrrXHiTcxv0Zkp1xuDYF+m4EQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=in.bosch.com;
	dkim=pass header.d=in.bosch.com header.i=@in.bosch.com header.a=rsa-sha256 header.s=selector2 header.b=R3UzSbIH;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798794074;
	bh=JnDoFel3qelOVdSMzQ75twpRpQIRY+y4EPwXAdNthLs=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FeZjfZJU0cjw35gWLb5kxRsOJbw8zdalInyQ3bwv3eE/TXEozbTzJGUkXdVX18Kzo
	 u7BK49jkbHh+jYOSgFdrdudw+kTdyWvWV1MQkELWEP+ZbqQagcboUVZp4Wnw1NvkYL
	 QkHFp/BQLBme5WSC+I5y8bixoS3uZTDcloHQI9gc5NTnEwD09serXha2Xjh6jkOJRK
	 yf0L711TooHtGRL2ae0MerR5CZwSSKnFIrie1JDDe2Q+tmlDyhzaevfJxZ6+96ywsL
	 +rdQbmNkw5XbrHqFt5y7/C/S9O+NOdrvCRCefBQl1QFPDKT+Q4vmN6h50moRh+9tah
	 lFe3vAwqig46g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4D3484074A;
	Fri,  1 Jan 2027 09:01:14 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7DEF512E6
 for <u-boot@lists.u-boot-project.org>; Fri,  1 Jan 2027 09:01:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6E3854074A
 for <u-boot@lists.u-boot-project.org>; Fri,  1 Jan 2027 09:01:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CSIIJEswYYOb for <u-boot@lists.u-boot-project.org>;
 Fri,  1 Jan 2027 09:01:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org C3FB240742
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::1;
 helo=db3pr0202cu003.outbound.protection.outlook.com;
 envelope-from=gireesh.hiremath@in.bosch.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=in.bosch.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=in.bosch.com header.i=@in.bosch.com header.a=rsa-sha256
 header.s=selector2 header.b=R3UzSbIH
Received: from DB3PR0202CU003.outbound.protection.outlook.com
 (mail-northeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::1])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C3FB240742
 for <u-boot@lists.u-boot-project.org>; Fri,  1 Jan 2027 09:01:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=in.bosch.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JnDoFel3qelOVdSMzQ75twpRpQIRY+y4EPwXAdNthLs=;
 b=R3UzSbIHwswaR1e5SHpC9umJKrg79GBWFkP+LeSGald4y/4vBJCPDjJRCS2vfau8ZnY09ToORFm7dY/sOcr47mYDx23/26/FEgJQjYqp/SQgdmR4ClwRBJOlvypJ9z4A/Ix3n4ufaHpRDyBOFs9E4blFYEzMrtmcQagktoRTuWtxclJ1xiSgeCQJDsclEBG7DNrXQnpt3LJJf4w9J3dYcMQyldDnLeeT0gM3ZpA++G84Cm3t2RCT0n9rKxkaiGxDq3X3+yy3MO3nEZL1S7EyjJiWZ1akq2+qpEt+DMoHWmOh/wKtvOLYhAlK/CZlhVyZCau+ayGMJPYjYpEY7bSXPA==
Received: from PA2PR10MB8580.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:41e::20)
 by AS8PR10MB6247.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P;
 Fri, 1 Jan 2027 09:01:05 +0000
Received: from PA2PR10MB8580.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::1022:4f13:4118:edcc]) by PA2PR10MB8580.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::1022:4f13:4118:edcc%6]) with mapi id 15.21.0779.010; Fri, 1 Jan 2027
 09:01:05 +0000
From: "Hiremath Gireesh (SX/EPT2-MM)" <Gireesh.Hiremath@in.bosch.com>
To: murat timar <murattimar@hotmail.com>
CC: "u-boot@lists.u-boot-project.org" <u-boot@lists.u-boot-project.org>
Subject: RE: am335x: guardian: Question about backlight brightness handling
Thread-Topic: am335x: guardian: Question about backlight brightness handling
Thread-Index: AQHdkK0A3GWNit1ef0edIYxRCTyLbrd4ef0Q
Date: Fri, 1 Jan 2027 09:01:05 +0000
Message-ID: <PA2PR10MB8580A4CFCEA031CC46ABB4D7A62EA@PA2PR10MB8580.EURPRD10.PROD.OUTLOOK.COM>
References: <AM0PR09MB2721EE485450B020EF146C85D35A2@AM0PR09MB2721.eurprd09.prod.outlook.com>
In-Reply-To: <AM0PR09MB2721EE485450B020EF146C85D35A2@AM0PR09MB2721.eurprd09.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-Mentions: murattimar@hotmail.com
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=in.bosch.com;
x-ms-traffictypediagnostic: PA2PR10MB8580:EE_|AS8PR10MB6247:EE_
x-ms-publictraffictype: Email
client-request-id: 536ef097-2b8f-4f19-a180-ad1af833cb9d
request-id: bfc82a17-a610-48d0-2544-08df67e5c4d8
x-ms-office365-filtering-correlation-id: bfc82a17-a610-48d0-2544-08df67e5c4d8
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|376014|366016|261223233116899003|1800799024|18002099003|22082099003|10067099003|261026140227099003|261022105027099003|261021121427099003|261102123227099003|261028144727099003|38070700021|261009223027099003|8096899003|11063799006|56012099006|5023799004;
x-microsoft-antispam-message-info: ok46sXbMXGQLN246jBeoNPqogUlgQCBmivPQ3EvFdx7j21Y+g27gjtcFLTtI5Vy6pqrNGcTojhp6/d0tgpZ2vBEJpQETaMy9CKY4yZFL71QvMYX44x0jnchyVgTXUC8s5CGYNgMcVwSQ5tw9jH2FbwQtEcBcBUfdLZwDiuZcYnyA6oDfpSKqwwoRmPwHID7gOlbOOBl/g9ITbb2iZ4qN+2P5vrp2Tr7mlkM6T34BgXzU5kTlfHt7lbW2Z07vLX5hApjMVgfLBSPvpiYkaq2HXH5tmfCVgWcUCdBM3o0Q6oEzD6K9MsggUW1IzQq0caiQoH0DcleH4FGOumhlrQcURieV2BEosWD1BVWN4VD/LYTQDXRAFGnkU85nQtUgmNxtpMt2m40XieqO4GS8266uIHLyDJsAARWLljvIIAHzHnOBRrhPHVU5D/bryW0syGckPex9nYfiw/CrZ2vqSHFsIiuX2iHLmP7D42JnHfXb8sG6lI+45DW2s0modRevod53H/2FKDD/HZOLfbfvmJJd6pLS/ki7r4kKw+OFxazYfwcs8BUd9bBdT/jGo3TaM/7Ft+xSxdci02rOZouizoRthzEKDxAYDRGJLB+krFGo0XwlKG85PGJCpol4O3xLIKQUZzQbMwrTlqmQ2YLcd/6f4lh1ozF155rJWZWKKhFpsnm43nRdMq0iJiaHY4lWMgS+9gG26+r9z7KT5gBrb5Pnge/yvB8gtZBGLYDeBRaPZ10=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(366016)(261223233116899003)(1800799024)(18002099003)(22082099003)(10067099003)(261026140227099003)(261022105027099003)(261021121427099003)(261102123227099003)(261028144727099003)(38070700021)(261009223027099003)(8096899003)(11063799006)(56012099006)(5023799004);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?U0IxNXJjVldjMVVBSDltVnlsTjc5WFMyYlA4NHRIb2hxZ3l0M2VhdW05bEFk?=
 =?utf-8?B?bmIzVjVlNUVMSnZFZ2hjKzd1MGJScUdQZUxVbWpJVVZ3bzZTQVdnUXVudURI?=
 =?utf-8?B?ck9yeVk1NWhJRkVhTWE4T1RjaTluZFE0ek1WUFg0RVZ4eElPUURGaXFhc1dz?=
 =?utf-8?B?dHA0bTUvNUk1RVl2ZmxnRXpaNGsxejFJSFpaS2lpTVRrNlhweDY0TXo4aWdq?=
 =?utf-8?B?WjVmaFBDK1RwRVlYVFo0WHVtTzFkZHYxRm9SL0JuTVhJak81Q0FSajdPREtz?=
 =?utf-8?B?RFMzNzJEUVJqTloxZjJScy9zTURDQ2w3T3BSSUkrZnJwd28za3RXY29yOFhR?=
 =?utf-8?B?NCtvaFJhaXBBbzgweEFtMEdob2dtSi85TEtuQld5UTlzRjZyYisrOEsrUHI1?=
 =?utf-8?B?TWZDeHp2dmRwR2lxQ29qZXAyWkVOSEhaVUlZSFozOHhmZzVJV2FFcEdSUlR3?=
 =?utf-8?B?TTRicVFjMkZLT21SRzR0bkpUdTEzV3lhenlIemRvbE9lb1dMeFBiSFFRemZM?=
 =?utf-8?B?eEl5QzJ4djhPVjZTNlFuOEs2M3k4b2pVUTZzVS9CYk5mNU85cGxNRGZCZVBI?=
 =?utf-8?B?YlFsdnJ6Y3lUZ2NlWmFHenJmWGtVNjc3L0dqdVJVWEVkQnJUT1JpbUk0K1oy?=
 =?utf-8?B?TEJETzNOVkpEUEFyRXFZTGxmU3BkVmNsMVI3YlFZaGoyUE9UblZ6NWZXK3JK?=
 =?utf-8?B?bTdmVXRLSFVvNTlENXp0d0phOStMVWdIU1lrTjFXNzNqOGVCYnlaQ3gxelVu?=
 =?utf-8?B?UHpkRXV3bXlWem8yd3ZwUWpBOWRQeFRaUE16VEVRU3A0dlVOSVVDNXlsTW1p?=
 =?utf-8?B?bldSRTlyY0lpSi9FU1JXbUVQRDdOS1g5VjJOSUdaSm95M041aFd0R0M1RnlJ?=
 =?utf-8?B?ZnZxbkFoOUM5cGZZbnVRakh3bThwZk9zd05XcE9EWXVUek5vTXRWRE4vRmZL?=
 =?utf-8?B?V00yV3hHdER3RDg0aTY5azRyTS9iUXNkNWlxL0ZnUFVnem5DNjNISWJNeXBm?=
 =?utf-8?B?eWxmL2tjb3AxQ2I3bTBZWER2RXVycytSSXZ1d2VYSnRYTm5jZTBab2hPVG1V?=
 =?utf-8?B?ZmlzTDZDYjN5T29LcFMrZHFJWkE2cXJoem5sOG1tNk9GN2ZubGxidzJBditL?=
 =?utf-8?B?UStFcmt4dGNHUGxtYmpPSGdnSUg5dEVKOVBOZ2VDd0lCZFFDcFIyWXRtOFNC?=
 =?utf-8?B?cytLRStvdHBTRTFKaWpmWVNtbTc4OHp1alFjRVlxRlk1RDZtZFRZMWY5c21z?=
 =?utf-8?B?bGZrd3IzMzB2Ty96T21MZ0FKU0l1MmlsRW9uVlRZQURXT3VkZGVRbUt0bVdK?=
 =?utf-8?B?TDFsNWV3Z2ZRUFpHVmIvaHBacXo1KzUzcGV0WU9MVFRncjZnWmt3Vk1OV2R5?=
 =?utf-8?B?ZGtsait2WEJsMWVOQ25BN25qeExMNHo1RmczcERWMUpXS3lPNHU3Y3lkY1A3?=
 =?utf-8?B?aWhVN0J1WE1OTy95dnc1WkpJS2IxSGppckhObXBJN0lZSUdQZ3V5czdzVldD?=
 =?utf-8?B?aDdtTEhUMWc1UWlQZllqN2krYVpDU2tPMWFvUzRZdGJmc0lRMWc5RlkwVE5w?=
 =?utf-8?B?d3RHb0F4SGs4VXR4YzZHK2w1eFRHb01GbFVNb0pURzhhSG1SVHBHbjFITkRB?=
 =?utf-8?B?UnFEbDFtSk56YzBFVGJBMHFQTkdIRi9QamlTbTlWOEZsc3pISUY0L0hnNnZt?=
 =?utf-8?B?S3dyWktJYnhvdmNKYzN1QXJyYkg2a2VDQTcrS210MFFIcEViZlZYVXA1NGgy?=
 =?utf-8?B?MW0vUEtCeDZVRjJuMUNhVWdRRWtmb0hnd0Iwbk55Slg2ZWptdFZSUUp5STNR?=
 =?utf-8?B?NG9pbG9SNVpDckFWMGJqQm9ta3Erd3lnV2o2UDFpOFVoUHduaDY5SjZYQ2RI?=
 =?utf-8?B?SlVvbXlydUkwTWNzK3BzYjNXSE0wYjdHTjdsNHhvbUd5cEtDNnphdXdMMlhr?=
 =?utf-8?B?YXcrdlc5Nnl4SFZKZEhuQm9zRXJOTDJadDFIbkczTDNRRlVRNUlQbEJKRlJy?=
 =?utf-8?B?UWtCckFtYjkyejdpdEFWVy9QTGIydG9sNnYwamJJb0JKaE03V2xVdTBocHZz?=
 =?utf-8?B?UU5lWmMwQ0pvZlNKNUFEYTlhdUt1a0RSMmh2SE1zUi8xVXNKRHpTRG9vNUdN?=
 =?utf-8?B?QW1UVmRGZUxaRnQzUnZKcy80dVVCUGQ3VzNpZHAybFpITnV4WllQQlMyY1gw?=
 =?utf-8?B?RSs4Sm00YjBlc3BjcUJ1ZW1rTHEvcjNMNzBqVWFiMDhnbWh2MmVVQTNtZDdN?=
 =?utf-8?B?REpvWlArVStSaWFLdWxJNEdBa1MvSThRK0hONFFpWUp0UmJNV2Z0NzVIaWJK?=
 =?utf-8?Q?IMHoZkPNGP0lFRgypJ?=
Content-Type: multipart/alternative;
 boundary="_000_PA2PR10MB8580A4CFCEA031CC46ABB4D7A62EAPA2PR10MB8580EURP_"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: in.bosch.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PA2PR10MB8580.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: bfc82a17-a610-48d0-2544-08df67e5c4d8
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Jan 2027 09:01:05.6778 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 0ae51e19-07c8-4e4b-bb6d-648ee58410f4
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: S8Jwn+EZ69u/DlO4FJNB2VHyrrV5wWpLD4k2XAcSheJkSzIfU4VDnXVl/JHCuxOQW01h2kcHysT8qzpSiUi2LQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR10MB6247
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--_000_PA2PR10MB8580A4CFCEA031CC46ABB4D7A62EAPA2PR10MB8580EURP_
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64

SEkgQG11cmF0IHRpbWFyPG1haWx0bzptdXJhdHRpbWFyQGhvdG1haWwuY29tPg0KDQpUaGUgaW50
ZW5zaW9uIGlzIHRvIHNldCBmdWxsIGJyaWdodG5lc3MuDQpZb3UgY2FuIHN1Ym1pdCB0aGUgcGF0
Y2ggdG8gZGlzY2FyZCB1bnJlYWNoYWJsZSBicmFuY2ggaW4gdGhlIGV4cHJlc3Npb24uDQoNCk1p
dCBmcmV1bmRsaWNoZW4gR3LDvMOfZW4gLyBCZXN0IHJlZ2FyZHMNCg0KR2lyZWVzaCBIaXJlbWF0
aA0K4oCLDQpGcm9tOiBtdXJhdCB0aW1hciA8bXVyYXR0aW1hckBob3RtYWlsLmNvbT4NClNlbnQ6
IFN1bmRheSwgRGVjZW1iZXIgMjAsIDIwMjYgMTE6MzkgUE0NClRvOiBIaXJlbWF0aCBHaXJlZXNo
IChTWC9FUFQyLU1NKSA8R2lyZWVzaC5IaXJlbWF0aEBpbi5ib3NjaC5jb20+DQpDYzogdS1ib290
QGxpc3RzLnUtYm9vdC1wcm9qZWN0Lm9yZw0KU3ViamVjdDogYW0zMzV4OiBndWFyZGlhbjogUXVl
c3Rpb24gYWJvdXQgYmFja2xpZ2h0IGJyaWdodG5lc3MgaGFuZGxpbmcNCg0KSGkgR2lyZWVzaCwN
CldoaWxlIHJldmlld2luZyBsY2RiYWNrbGlnaHRfZW4oKSBpbiBib2FyZC9ib3NjaC9ndWFyZGlh
bi9ib2FyZC5jLCBJIG5vdGljZWQgdGhhdCBhIGJyaWdodG5lc3MgdmFsdWUgb2YgemVybyBpcyBj
b252ZXJ0ZWQgdG8gOTkuDQpUaGlzIG1ha2VzIHRoZSAweDAyIGJyYW5jaCBpbiB0aGUgZm9sbG93
aW5nIGV4cHJlc3Npb24gdW5yZWFjaGFibGU6DQpicmlnaHRuZXNzICE9IDAgPyAweDBBIDogMHgw
Mg0KDQpBY2NvcmRpbmcgdG8gdGhlIFRQUzY1MjE3IGRhdGFzaGVldCAoU2VjdGlvbiA4LjYuOSwg
VGFibGUgOSksIHRoZXNlIHR3byB2YWx1ZXMgZGlmZmVyIG9ubHkgaW4gdGhlIElTSU5LX0VOIGJp
dCwgd2hpY2ggZW5hYmxlcyBvciBkaXNhYmxlcyB0aGUgTEVEIGN1cnJlbnQgc2lua3MuDQpJcyBp
dCBpbnRlbnRpb25hbCB0aGF0IHNldHRpbmcgYmFja2xpZ2h0X2JyaWdodG5lc3M9MCByZXN1bHRz
IGluIGZ1bGwgYnJpZ2h0bmVzcywgb3Igc2hvdWxkIGl0IGRpc2FibGUgdGhlIGJhY2tsaWdodD8N
CklmIHRoaXMgaXMgdW5pbnRlbmRlZCwgSSB3b3VsZCBiZSBoYXBweSB0byBzdWJtaXQgYSBwYXRj
aC4NCkJlc3QgcmVnYXJkcywNCk11cmF0IFRpbWFyDQoNCg==

--_000_PA2PR10MB8580A4CFCEA031CC46ABB4D7A62EAPA2PR10MB8580EURP_
Content-Type: text/html; charset="utf-8"
Content-Transfer-Encoding: base64

PGh0bWwgeG1sbnM6dj0idXJuOnNjaGVtYXMtbWljcm9zb2Z0LWNvbTp2bWwiIHhtbG5zOm89InVy
bjpzY2hlbWFzLW1pY3Jvc29mdC1jb206b2ZmaWNlOm9mZmljZSIgeG1sbnM6dz0idXJuOnNjaGVt
YXMtbWljcm9zb2Z0LWNvbTpvZmZpY2U6d29yZCIgeG1sbnM6bT0iaHR0cDovL3NjaGVtYXMubWlj
cm9zb2Z0LmNvbS9vZmZpY2UvMjAwNC8xMi9vbW1sIiB4bWxucz0iaHR0cDovL3d3dy53My5vcmcv
VFIvUkVDLWh0bWw0MCI+DQo8aGVhZD4NCjxtZXRhIGh0dHAtZXF1aXY9IkNvbnRlbnQtVHlwZSIg
Y29udGVudD0idGV4dC9odG1sOyBjaGFyc2V0PXV0Zi04Ij4NCjxtZXRhIG5hbWU9IkdlbmVyYXRv
ciIgY29udGVudD0iTWljcm9zb2Z0IFdvcmQgMTUgKGZpbHRlcmVkIG1lZGl1bSkiPg0KPHN0eWxl
PjwhLS0NCi8qIEZvbnQgRGVmaW5pdGlvbnMgKi8NCkBmb250LWZhY2UNCgl7Zm9udC1mYW1pbHk6
IkNhbWJyaWEgTWF0aCI7DQoJcGFub3NlLTE6MiA0IDUgMyA1IDQgNiAzIDIgNDt9DQpAZm9udC1m
YWNlDQoJe2ZvbnQtZmFtaWx5OkNhbGlicmk7DQoJcGFub3NlLTE6MiAxNSA1IDIgMiAyIDQgMyAy
IDQ7fQ0KQGZvbnQtZmFjZQ0KCXtmb250LWZhbWlseTpBcHRvczsNCglwYW5vc2UtMToyIDExIDAg
NCAyIDIgMiAyIDIgNDt9DQovKiBTdHlsZSBEZWZpbml0aW9ucyAqLw0KcC5Nc29Ob3JtYWwsIGxp
Lk1zb05vcm1hbCwgZGl2Lk1zb05vcm1hbA0KCXttYXJnaW46MGluOw0KCWZvbnQtc2l6ZToxMi4w
cHQ7DQoJZm9udC1mYW1pbHk6IkFwdG9zIixzYW5zLXNlcmlmO30NCmNvZGUNCgl7bXNvLXN0eWxl
LXByaW9yaXR5Ojk5Ow0KCWZvbnQtZmFtaWx5OiJDb3VyaWVyIE5ldyI7fQ0Kc3Bhbi5FbWFpbFN0
eWxlMjANCgl7bXNvLXN0eWxlLXR5cGU6cGVyc29uYWwtcmVwbHk7DQoJZm9udC1mYW1pbHk6IkFw
dG9zIixzYW5zLXNlcmlmOw0KCWNvbG9yOndpbmRvd3RleHQ7fQ0KLk1zb0NocERlZmF1bHQNCgl7
bXNvLXN0eWxlLXR5cGU6ZXhwb3J0LW9ubHk7DQoJZm9udC1zaXplOjEwLjBwdDsNCgltc28tbGln
YXR1cmVzOm5vbmU7fQ0KQHBhZ2UgV29yZFNlY3Rpb24xDQoJe3NpemU6OC41aW4gMTEuMGluOw0K
CW1hcmdpbjoxLjBpbiAxLjBpbiAxLjBpbiAxLjBpbjt9DQpkaXYuV29yZFNlY3Rpb24xDQoJe3Bh
Z2U6V29yZFNlY3Rpb24xO30NCi0tPjwvc3R5bGU+PCEtLVtpZiBndGUgbXNvIDldPjx4bWw+DQo8
bzpzaGFwZWRlZmF1bHRzIHY6ZXh0PSJlZGl0IiBzcGlkbWF4PSIxMDI2IiAvPg0KPC94bWw+PCFb
ZW5kaWZdLS0+PCEtLVtpZiBndGUgbXNvIDldPjx4bWw+DQo8bzpzaGFwZWxheW91dCB2OmV4dD0i
ZWRpdCI+DQo8bzppZG1hcCB2OmV4dD0iZWRpdCIgZGF0YT0iMSIgLz4NCjwvbzpzaGFwZWxheW91
dD48L3htbD48IVtlbmRpZl0tLT4NCjwvaGVhZD4NCjxib2R5IGxhbmc9IkVOLVVTIiBsaW5rPSIj
NDY3ODg2IiB2bGluaz0iIzk2NjA3RCIgc3R5bGU9IndvcmQtd3JhcDpicmVhay13b3JkIj4NCjxk
aXYgY2xhc3M9IldvcmRTZWN0aW9uMSI+DQo8cCBjbGFzcz0iTXNvTm9ybWFsIj48c3BhbiBzdHls
ZT0iZm9udC1zaXplOjExLjBwdCI+SEkgPGEgaWQ9Ik9XQUFNMTFDMzdCNEIzOUFDNEVDQzgyNDRD
MzMxN0E2NjM5N0EiIGhyZWY9Im1haWx0bzptdXJhdHRpbWFyQGhvdG1haWwuY29tIj4NCjxzcGFu
IHN0eWxlPSJmb250LWZhbWlseTomcXVvdDtBcHRvcyZxdW90OyxzYW5zLXNlcmlmO3RleHQtZGVj
b3JhdGlvbjpub25lIj5AbXVyYXQgdGltYXI8L3NwYW4+PC9hPjxvOnA+PC9vOnA+PC9zcGFuPjwv
cD4NCjxwIGNsYXNzPSJNc29Ob3JtYWwiPjxzcGFuIHN0eWxlPSJmb250LXNpemU6MTEuMHB0Ij48
bzpwPiZuYnNwOzwvbzpwPjwvc3Bhbj48L3A+DQo8cCBjbGFzcz0iTXNvTm9ybWFsIj48c3BhbiBz
dHlsZT0iZm9udC1zaXplOjExLjBwdCI+VGhlIGludGVuc2lvbiBpcyB0byBzZXQgZnVsbCBicmln
aHRuZXNzLjxvOnA+PC9vOnA+PC9zcGFuPjwvcD4NCjxwIGNsYXNzPSJNc29Ob3JtYWwiPjxzcGFu
IHN0eWxlPSJmb250LXNpemU6MTEuMHB0Ij5Zb3UgY2FuIHN1Ym1pdCB0aGUgcGF0Y2ggdG8gZGlz
Y2FyZA0KPC9zcGFuPjxzcGFuIHN0eWxlPSJmb250LWZhbWlseTomcXVvdDtDYWxpYnJpJnF1b3Q7
LHNhbnMtc2VyaWY7Y29sb3I6YmxhY2siPnVucmVhY2hhYmxlIGJyYW5jaCBpbiB0aGUgZXhwcmVz
c2lvbi48L3NwYW4+PHNwYW4gc3R5bGU9ImZvbnQtc2l6ZToxMS4wcHQiPjxvOnA+PC9vOnA+PC9z
cGFuPjwvcD4NCjxwIGNsYXNzPSJNc29Ob3JtYWwiPjxzcGFuIHN0eWxlPSJmb250LXNpemU6MTEu
MHB0Ij48bzpwPiZuYnNwOzwvbzpwPjwvc3Bhbj48L3A+DQo8ZGl2Pg0KPHAgY2xhc3M9Ik1zb05v
cm1hbCI+PHNwYW4gc3R5bGU9ImZvbnQtc2l6ZToxMC4wcHQ7Zm9udC1mYW1pbHk6JnF1b3Q7QXJp
YWwmcXVvdDssc2Fucy1zZXJpZjtjb2xvcjpibGFjayI+TWl0IGZyZXVuZGxpY2hlbiBHcsO8w59l
biAvIEJlc3QgcmVnYXJkczxicj4NCjxicj4NCjxiPkdpcmVlc2ggSGlyZW1hdGg8L2I+IDxvOnA+
PC9vOnA+PC9zcGFuPjwvcD4NCjxwIGNsYXNzPSJNc29Ob3JtYWwiPjxzcGFuIHN0eWxlPSJmb250
LXNpemU6MTAuMHB0O2ZvbnQtZmFtaWx5OiZxdW90O0FyaWFsJnF1b3Q7LHNhbnMtc2VyaWY7Y29s
b3I6YmxhY2siPuKAizwvc3Bhbj48c3BhbiBzdHlsZT0iZm9udC1zaXplOjExLjBwdCI+PG86cD48
L286cD48L3NwYW4+PC9wPg0KPC9kaXY+DQo8ZGl2Pg0KPGRpdiBzdHlsZT0iYm9yZGVyOm5vbmU7
Ym9yZGVyLXRvcDpzb2xpZCAjRTFFMUUxIDEuMHB0O3BhZGRpbmc6My4wcHQgMGluIDBpbiAwaW4i
Pg0KPHAgY2xhc3M9Ik1zb05vcm1hbCI+PGI+PHNwYW4gc3R5bGU9ImZvbnQtc2l6ZToxMS4wcHQ7
Zm9udC1mYW1pbHk6JnF1b3Q7Q2FsaWJyaSZxdW90OyxzYW5zLXNlcmlmIj5Gcm9tOjwvc3Bhbj48
L2I+PHNwYW4gc3R5bGU9ImZvbnQtc2l6ZToxMS4wcHQ7Zm9udC1mYW1pbHk6JnF1b3Q7Q2FsaWJy
aSZxdW90OyxzYW5zLXNlcmlmIj4gbXVyYXQgdGltYXIgJmx0O211cmF0dGltYXJAaG90bWFpbC5j
b20mZ3Q7DQo8YnI+DQo8Yj5TZW50OjwvYj4gU3VuZGF5LCBEZWNlbWJlciAyMCwgMjAyNiAxMToz
OSBQTTxicj4NCjxiPlRvOjwvYj4gSGlyZW1hdGggR2lyZWVzaCAoU1gvRVBUMi1NTSkgJmx0O0dp
cmVlc2guSGlyZW1hdGhAaW4uYm9zY2guY29tJmd0Ozxicj4NCjxiPkNjOjwvYj4gdS1ib290QGxp
c3RzLnUtYm9vdC1wcm9qZWN0Lm9yZzxicj4NCjxiPlN1YmplY3Q6PC9iPiBhbTMzNXg6IGd1YXJk
aWFuOiBRdWVzdGlvbiBhYm91dCBiYWNrbGlnaHQgYnJpZ2h0bmVzcyBoYW5kbGluZzxvOnA+PC9v
OnA+PC9zcGFuPjwvcD4NCjwvZGl2Pg0KPC9kaXY+DQo8cCBjbGFzcz0iTXNvTm9ybWFsIj48bzpw
PiZuYnNwOzwvbzpwPjwvcD4NCjxkaXYgc3R5bGU9Im1hcmdpbi10b3A6MTIuMHB0O21hcmdpbi1i
b3R0b206MTIuMHB0Ij4NCjxwIGNsYXNzPSJNc29Ob3JtYWwiIHN0eWxlPSJiYWNrZ3JvdW5kOndo
aXRlIj48c3BhbiBzdHlsZT0iZm9udC1mYW1pbHk6JnF1b3Q7Q2FsaWJyaSZxdW90OyxzYW5zLXNl
cmlmO2NvbG9yOmJsYWNrIj5IaSBHaXJlZXNoLDxvOnA+PC9vOnA+PC9zcGFuPjwvcD4NCjwvZGl2
Pg0KPGRpdiBzdHlsZT0ibWFyZ2luLXRvcDoxMi4wcHQ7bWFyZ2luLWJvdHRvbToxMi4wcHQiPg0K
PHAgY2xhc3M9Ik1zb05vcm1hbCIgc3R5bGU9ImJhY2tncm91bmQ6d2hpdGUiPjxzcGFuIHN0eWxl
PSJmb250LWZhbWlseTomcXVvdDtDYWxpYnJpJnF1b3Q7LHNhbnMtc2VyaWY7Y29sb3I6YmxhY2si
PldoaWxlIHJldmlld2luZw0KPC9zcGFuPjxjb2RlPjxzcGFuIHN0eWxlPSJmb250LXNpemU6MTAu
MHB0O2NvbG9yOmJsYWNrIj5sY2RiYWNrbGlnaHRfZW4oKTwvc3Bhbj48L2NvZGU+PHNwYW4gc3R5
bGU9ImZvbnQtZmFtaWx5OiZxdW90O0NhbGlicmkmcXVvdDssc2Fucy1zZXJpZjtjb2xvcjpibGFj
ayI+IGluDQo8L3NwYW4+PGNvZGU+PHNwYW4gc3R5bGU9ImZvbnQtc2l6ZToxMC4wcHQ7Y29sb3I6
YmxhY2siPmJvYXJkL2Jvc2NoL2d1YXJkaWFuL2JvYXJkLmM8L3NwYW4+PC9jb2RlPjxzcGFuIHN0
eWxlPSJmb250LWZhbWlseTomcXVvdDtDYWxpYnJpJnF1b3Q7LHNhbnMtc2VyaWY7Y29sb3I6Ymxh
Y2siPiwgSSBub3RpY2VkIHRoYXQgYSBicmlnaHRuZXNzIHZhbHVlIG9mIHplcm8gaXMgY29udmVy
dGVkIHRvIDk5LjxvOnA+PC9vOnA+PC9zcGFuPjwvcD4NCjwvZGl2Pg0KPGRpdiBzdHlsZT0ibWFy
Z2luLXRvcDoxMi4wcHQ7bWFyZ2luLWJvdHRvbToxMi4wcHQiPg0KPHAgY2xhc3M9Ik1zb05vcm1h
bCIgc3R5bGU9ImJhY2tncm91bmQ6d2hpdGUiPjxzcGFuIHN0eWxlPSJmb250LWZhbWlseTomcXVv
dDtDYWxpYnJpJnF1b3Q7LHNhbnMtc2VyaWY7Y29sb3I6YmxhY2siPlRoaXMgbWFrZXMgdGhlDQo8
L3NwYW4+PGNvZGU+PHNwYW4gc3R5bGU9ImZvbnQtc2l6ZToxMC4wcHQ7Y29sb3I6YmxhY2siPjB4
MDI8L3NwYW4+PC9jb2RlPjxzcGFuIHN0eWxlPSJmb250LWZhbWlseTomcXVvdDtDYWxpYnJpJnF1
b3Q7LHNhbnMtc2VyaWY7Y29sb3I6YmxhY2siPiBicmFuY2ggaW4gdGhlIGZvbGxvd2luZyBleHBy
ZXNzaW9uIHVucmVhY2hhYmxlOjxvOnA+PC9vOnA+PC9zcGFuPjwvcD4NCjwvZGl2Pg0KPHAgY2xh
c3M9Ik1zb05vcm1hbCIgc3R5bGU9ImJhY2tncm91bmQ6d2hpdGUiPjxzcGFuIHN0eWxlPSJmb250
LWZhbWlseTomcXVvdDtDYWxpYnJpJnF1b3Q7LHNhbnMtc2VyaWY7Y29sb3I6YmxhY2siPmJyaWdo
dG5lc3MgIT0gMCA/IDB4MEEgOiAweDAyJm5ic3A7PG86cD48L286cD48L3NwYW4+PC9wPg0KPHAg
Y2xhc3M9Ik1zb05vcm1hbCIgc3R5bGU9ImJhY2tncm91bmQ6d2hpdGUiPjxzcGFuIHN0eWxlPSJm
b250LWZhbWlseTomcXVvdDtDYWxpYnJpJnF1b3Q7LHNhbnMtc2VyaWY7Y29sb3I6YmxhY2siPjxv
OnA+Jm5ic3A7PC9vOnA+PC9zcGFuPjwvcD4NCjxwIGNsYXNzPSJNc29Ob3JtYWwiIHN0eWxlPSJi
YWNrZ3JvdW5kOndoaXRlIj48c3BhbiBzdHlsZT0iZm9udC1mYW1pbHk6JnF1b3Q7Q2FsaWJyaSZx
dW90OyxzYW5zLXNlcmlmO2NvbG9yOmJsYWNrIj5BY2NvcmRpbmcgdG8gdGhlIFRQUzY1MjE3IGRh
dGFzaGVldCAoU2VjdGlvbiA4LjYuOSwgVGFibGUgOSksIHRoZXNlIHR3byB2YWx1ZXMgZGlmZmVy
IG9ubHkgaW4gdGhlIElTSU5LX0VOIGJpdCwgd2hpY2ggZW5hYmxlcyBvciBkaXNhYmxlcyB0aGUg
TEVEIGN1cnJlbnQNCiBzaW5rcy48bzpwPjwvbzpwPjwvc3Bhbj48L3A+DQo8ZGl2IHN0eWxlPSJt
YXJnaW4tdG9wOjEyLjBwdDttYXJnaW4tYm90dG9tOjEyLjBwdCI+DQo8cCBjbGFzcz0iTXNvTm9y
bWFsIiBzdHlsZT0iYmFja2dyb3VuZDp3aGl0ZSI+PHNwYW4gc3R5bGU9ImZvbnQtZmFtaWx5OiZx
dW90O0NhbGlicmkmcXVvdDssc2Fucy1zZXJpZjtjb2xvcjpibGFjayI+SXMgaXQgaW50ZW50aW9u
YWwgdGhhdCBzZXR0aW5nIGJhY2tsaWdodF9icmlnaHRuZXNzPTAgcmVzdWx0cyBpbiBmdWxsIGJy
aWdodG5lc3MsIG9yIHNob3VsZCBpdCBkaXNhYmxlIHRoZSBiYWNrbGlnaHQ/PG86cD48L286cD48
L3NwYW4+PC9wPg0KPC9kaXY+DQo8ZGl2IHN0eWxlPSJtYXJnaW4tdG9wOjEyLjBwdDttYXJnaW4t
Ym90dG9tOjEyLjBwdCI+DQo8cCBjbGFzcz0iTXNvTm9ybWFsIiBzdHlsZT0iYmFja2dyb3VuZDp3
aGl0ZSI+PHNwYW4gc3R5bGU9ImZvbnQtZmFtaWx5OiZxdW90O0NhbGlicmkmcXVvdDssc2Fucy1z
ZXJpZjtjb2xvcjpibGFjayI+SWYgdGhpcyBpcyB1bmludGVuZGVkLCBJIHdvdWxkIGJlIGhhcHB5
IHRvIHN1Ym1pdCBhIHBhdGNoLjxvOnA+PC9vOnA+PC9zcGFuPjwvcD4NCjwvZGl2Pg0KPGRpdiBz
dHlsZT0ibWFyZ2luLXRvcDoxMi4wcHQ7bWFyZ2luLWJvdHRvbToxMi4wcHQiPg0KPHAgY2xhc3M9
Ik1zb05vcm1hbCIgc3R5bGU9ImJhY2tncm91bmQ6d2hpdGUiPjxzcGFuIHN0eWxlPSJmb250LWZh
bWlseTomcXVvdDtDYWxpYnJpJnF1b3Q7LHNhbnMtc2VyaWY7Y29sb3I6YmxhY2siPkJlc3QgcmVn
YXJkcyw8YnI+DQpNdXJhdCBUaW1hcjxvOnA+PC9vOnA+PC9zcGFuPjwvcD4NCjwvZGl2Pg0KPHAg
Y2xhc3M9Ik1zb05vcm1hbCI+PHNwYW4gc3R5bGU9ImZvbnQtZmFtaWx5OiZxdW90O0NhbGlicmkm
cXVvdDssc2Fucy1zZXJpZjtjb2xvcjpibGFjayI+PG86cD4mbmJzcDs8L286cD48L3NwYW4+PC9w
Pg0KPC9kaXY+DQo8L2JvZHk+DQo8L2h0bWw+DQo=

--_000_PA2PR10MB8580A4CFCEA031CC46ABB4D7A62EAPA2PR10MB8580EURP_--
