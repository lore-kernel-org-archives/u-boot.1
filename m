Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D44C606A69F
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 13:27:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=IhV+ciOU;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=infineon.com header.i=@infineon.com header.a=rsa-sha256 header.s=IFXMAIL header.b=Ad7L/wSV;
	dkim=pass (1024-bit key, unprotected) header.d=infineon.onmicrosoft.com header.i=@infineon.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-infineon-onmicrosoft-com header.b=pRlm9sEF
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5C6FB40EB4;
	Fri, 18 Dec 2026 13:27:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yi23D5NetXg7; Fri, 18 Dec 2026 13:27:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A86EA40EC7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797600473;
	b=SC7feGBf8xmVNAegQ/9u+JV2LEbCwt17HmOImlTI0jPmb2M4cJUi+JO5LIhvGMI1pYmr
	 6JbFkvAhTqUUgz9JWDTcKt2icZFU3Uoat1XPtQY79q49I1tn4V/bihv7Ta4vBPbEyZTIj
	 k4/2KqLGnRT7FcMWkjlYShk4ulj74rJbmK6I4tqQD6MeT+Itak8n3xgJ4e6yZFjTr4zhP
	 01WYH/0AVuBKlomlt+DM6u6NM47Bv1EnnN6DR8Igo/OFyjB9gHHKwgg39gcw7ofHcHvkW
	 3n68Oito3cvql+jMMsmmM8vpku7GYvz1YSIorIJhuTUmduZsil1lmNT0wO5jh2q0q1Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797600473;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:Received:
	 Received:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=hc6TIiXrjFe8cP6PBtpoC1lVFMG1tvu7xZyfzfG5vLs=;
	b=YHrD1KVKfmDrsQYUv9L92s315UpE93KbbIEJQiRtkehVEXD+QBLKQyCXNF2+0e2b+KRG
	 WvkCq9NU2CerBcQsYY2O27CspzXIq/BevLzUD6LRy52k9Tc+jsWlOkzFgfX1qFbomM+4t
	 RTDVfRkfMi+0QE7sdb6bMLNshis7nK/CemJ6ioxI9b4K4KeSpG8t1WAUSBurbqyQVlMcM
	 ykBxAoPKzAne4sL7FNptoCxspAuYFJdoiZiyAXl5+B/a+P6Fc8Hrplpb0Uoi6Hv4ap/Sf
	 BejeJuPMY740K33JnzRkY2LUCCh8EsZX5uNvl38VM8N8RXH40aZYIMXZkbpW3QpgMKA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797600473;
	bh=hc6TIiXrjFe8cP6PBtpoC1lVFMG1tvu7xZyfzfG5vLs=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=IhV+ciOU7PShCXgvbzolw6njRfZgzGphtXcOBiTYx1Pwho9VqV85r//MwXAlr8ajB
	 PNyEi8fGy0iS0mZm7qRsnWOIaVJsTXJ8x0WlkMl3MSxiOoS1wLzXR7nI5dXvnq6Di0
	 Zj2a/uiJudhQAJTBrSj8z6fROs/IwUeMOFj+Z52WLWJIxT1njVJDTdguu/Cvy4dDqy
	 2O+g0GMme2i9FvBqLp4R3xvXaYl5y0GNmIP1jKvtoWQmSeO0M5ifTQyym1riEjUGwx
	 LpBZRQTUzGc4rBmgSKE878hlg0vPAGyOec2R05bhI6mWxtI584ZpyAwQf9WA9v9rZT
	 AEqlP6UKjW5xA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A86EA40EC7;
	Fri, 18 Dec 2026 13:27:53 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 210412B1
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 06:43:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0597C402F5
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 06:43:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eCmk3f9kYffR for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 06:43:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org A477B4008F
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=217.10.52.204
X-Greylist: delayed 304 seconds by postgrey-1.37 at util1.osuosl.org;
 Fri, 18 Dec 2026 06:43:38 UTC
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=infineon.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key, unprotected) header.d=infineon.com
 header.i=@infineon.com header.a=rsa-sha256 header.s=IFXMAIL header.b=Ad7L/wSV;
 dkim=pass (1024-bit key,
 unprotected) header.d=infineon.onmicrosoft.com
 header.i=@infineon.onmicrosoft.com header.a=rsa-sha256
 header.s=selector2-infineon-onmicrosoft-com header.b=pRlm9sEF
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=217.10.52.204;
 helo=smtp9.infineon.com; envelope-from=takahiro.kuwano@infineon.com;
 receiver=<UNKNOWN> 
Received: from smtp9.infineon.com (smtp9.infineon.com [217.10.52.204])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A477B4008F
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 06:43:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
 d=infineon.com; i=@infineon.com; q=dns/txt; s=IFXMAIL;
 t=1797576219; x=1829112219;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=hc6TIiXrjFe8cP6PBtpoC1lVFMG1tvu7xZyfzfG5vLs=;
 b=Ad7L/wSVEbrekNGEgUwoVps05v2ghL8Kf2PLmcUlVM6Ba9wKAXEzfTHJ
 5U/s2XnJpQuWlYp9HHZmTParsa4eU+qUPRh9ZsMXEyT4TEYp7DNVR40My
 un/B6j5mxhNIeNPpbArbv5WgNAUoRKuwReoUsRNhYAAar04gB0DFU2ery A=;
X-CSE-ConnectionGUID: oOfK7E/xSgWjkph7t696eg==
X-CSE-MsgGUID: O+2+uj5fQKCKfPMBqlRmJA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="122940452"
X-IronPort-AV: E=Sophos;i="6.29,107,1794870000"; d="scan'208";a="122940452"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO MUCSE819.infineon.com) ([172.23.29.45])
 by smtp9.infineon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 07:34:31 +0100
Received: from MUCSE818.infineon.com (172.23.29.44) by MUCSE819.infineon.com
 (172.23.29.45) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 07:34:30 +0100
Received: from MUCSE821.infineon.com (172.23.29.47) by MUCSE818.infineon.com
 (172.23.29.44) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 07:34:30 +0100
Received: from DMUCS0010.ifxdmz.net (10.32.24.68) by MUCSE821.infineon.com
 (172.23.29.47) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Fri, 18 Dec 2026 07:34:30 +0100
Received: from AM0PR07CU002.outbound.protection.outlook.com (40.93.65.71) by
 ifxsmtp-edge.infineon.com (10.32.8.116) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 07:34:30 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=infineon.onmicrosoft.com; s=selector2-infineon-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hc6TIiXrjFe8cP6PBtpoC1lVFMG1tvu7xZyfzfG5vLs=;
 b=pRlm9sEFKgHd5TeCAXmFkfZKGpbvn9HFpqjSWox+S78HIDk1sOlePSatyxw3YfIm7YwZ8PdZGY2DLxE9b5xO+x/rtUB+wbSb6ZiTdGhU0RUEix4B4OlopIrGMGfBFdWSghJkmYO10fdqIA7miGCL28A6bGsnfVweaVSK9GQDINk=
Received: from MA9PR03MB672438.eurprd03.prod.outlook.com
 (2603:10a6:250:101::14) by AS4PR03MB8279.eurprd03.prod.outlook.com with HTTP
 via P2P; Fri, 18 Dec 2026 06:34:28 +0000
Received: from MA9PR03MB672438.eurprd03.prod.outlook.com
 ([fe80::bc79:b6b8:9e94:bb18]) by MA9PR03MB672438.eurprd03.prod.outlook.com
 ([fe80::bc79:b6b8:9e94:bb18%3]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 06:34:28 +0000
From: <Takahiro.Kuwano@infineon.com>
To: <bastien.curutchet@bootlin.com>, <u-boot@lists.u-boot-project.org>
CC: <thomas.petazzoni@bootlin.com>, <vigneshr@ti.com>, <trini@konsulko.com>,
 <aristo.chen@canonical.com>, <chengminglin@mxic.com.tw>,
 <linchengming884@gmail.com>, <alvinzhou@mxic.com.tw>,
 <Tudor.Ambarus@microchip.com>, <Cyrille.Pitchen@microchip.com>,
 <miquel.raynal@bootlin.com>
Subject: RE: [PATCH 0/5] mtd: spi-nor: add generic flash support
Thread-Topic: [PATCH 0/5] mtd: spi-nor: add generic flash support
Thread-Index: AQHdgnXfAPmcBLPBx0m/25Vxq8tgF7dhiR0AgADjQNA=
Date: Fri, 18 Dec 2026 06:34:28 +0000
Message-ID: <MA9PR03MB672438F1E8D8DACD531E706AEE935C2@MA9PR03MB672438.eurprd03.prod.outlook.com>
References: <20261202-spi-nor-sfdp-v1-0-7da74b91566d@bootlin.com>
 <e9fe73d5-7403-4dcc-9125-bf76004dedfa@bootlin.com>
In-Reply-To: <e9fe73d5-7403-4dcc-9125-bf76004dedfa@bootlin.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=infineon.com;
x-ms-traffictypediagnostic: MA9PR03MB672438:EE_|AS4PR03MB8279:EE_
x-ms-publictraffictype: Email
client-request-id: 264219a4-14ac-4465-a80a-f5261b3524a3
request-id: 6f506908-d219-491e-350b-08df5cd0f78c
x-ms-office365-filtering-correlation-id: 6f506908-d219-491e-350b-08df5cd0f78c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|7416014|376014|18002099003|22082099003|38070700021|10067099003|261022075727099003|261022105027099003|261028144727099003|261026140227099003|261021121427099003|261102123227099003|6133799003|11063799006|56012099006|4143699003|3023799007;
x-microsoft-antispam-message-info: w0zKqfdZPFdZKiyv+flbb2uS+SY1HMUw1ZjjDNgeBC6ETPCF92tQ6AcYZyVYb7diSDSjGZCDj0ufkG6qT6mfAXgph6Hd5iDLEn3W5oaFkJHWBHql7egdGELOLdVzFhqhCZ5zuyp2DqAixnXLz/eMopSdI4xDGbLjWy8DoTFsu25tHNtFQJo+s5qXAMznayk4MvUB5JK3ZuuqzW5ukA4MJMOi+Qhi8CpZ4C2ohAFG43A/O+GUJ6O4z+VPUN+sgnKN9ScPpyY4RwiF0A4KvuXUhKfuhSXXPEnMeSJvYf/x/yb94SfUxxgZXgbkVNX4iBeLu23gY+sdSfARK5v0BV7O1WcGduftyGHyJFpYzD9XS5aO8+aaYDdDPkcEoBMwJ78x8eFyCcIPe8PbLTpKe3YodGg5caZrqOj3WSRnOmUCFrgaSck0gmnUOumfVbfngo59/pwktb2GlNaf5mEPSIhK3s0peMRkLHfyXf5aN5u9cg/W/qkmY1UKO0wuGk0BZDXsY/+FYATUdGtI16DiYpUMfP316Y8ePUf6+RFlndkkkV6HZ6hzh47bVKrjK6QOLdvIFiYp+YK1q3k1llFTAc6N07fM6sl0WsUzbBb8I1XTLInhd0Z4zUAietDD7dF+Nsbv78Ws/dtO/mvdTVj0ok0hZIlqCCDJgHwhcz+b/OUUe+0d7cyzodar9rlvm9JJvZCHQkLaaFbg0KLuQ15XFthWu+oUMH6CS9bAzfqxzk4XZOU=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(7416014)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261022075727099003)(261022105027099003)(261028144727099003)(261026140227099003)(261021121427099003)(261102123227099003)(6133799003)(11063799006)(56012099006)(4143699003)(3023799007);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?WGpVUUFKM3lRTWJoWm9kVmMxS1gvRStIMDQ0WW9yMjhjM0oxUkd5ZHZ6ZkxR?=
 =?utf-8?B?VHZadHBPN1prZDFmVTdRL0xzWk9ja0xwaTlYWXJqN3V6Wng2ZnVyYko0Z2sy?=
 =?utf-8?B?eW5vWXJMTVZzcndKN0JFMExmZjJGMFpRZldsNDJSd0pmSjlJZ3RQNlR5RFg2?=
 =?utf-8?B?YXJNaWp4RU0rdkR6M3dyTitLNjNJbWRINC9tMkw5OGRpMC9KRyswQXhYLzNu?=
 =?utf-8?B?WHZoc0ZCeGVqOXlSc2t0aTRoRkRhK3htc1AyWTNISWJpWE90cU45ZStsNlMx?=
 =?utf-8?B?SkJjOUdjcFRLV3VacGVmS1FNdlBsbDU3YXQ4OUNBaHZCUnZVS1Q4RUd3Y0d5?=
 =?utf-8?B?MzdHSnpkcS9wS1JOSGlYb0FBMzl4T3l2eHprZXJ6UWJ0b1lqOFEzVThIN1Uz?=
 =?utf-8?B?RjhtRzhOR0FOZVdMRHVGUG9wM21oOCtVZ2Y1SFNSSTEzUnVFeDVUNksrSVZs?=
 =?utf-8?B?WmhRODBwcktGaTVad0FBcGZkTlU5MG1DQVpqVk1icDhUUFpRUnB5TDZqM2k0?=
 =?utf-8?B?NnFWeTFWbzhYUDdic0ZKY2d4dVhDRHhKQnBHa1hBMVY3WDJ4YTVUKzFsWUFx?=
 =?utf-8?B?RmJsc2FoOFh3ZzNESno0VXgxQTkvWWVmMm1qZDVyMUlZMDc0enVYcTlGcllL?=
 =?utf-8?B?eXMzQi9ubCs5b0pjMUg2dEVMc2tvYWRyZElwWFkyS2NWRUNMWUVWcFNKZVR0?=
 =?utf-8?B?VDZuMjc1OUkvYjI1enkxb3FlQUdqNUNCU3dRRXFSblhsUHM1WEJBeHFQVWZC?=
 =?utf-8?B?SURMQ252eTBsU2tWQWlialIwRXNoTWdwTVJGZ0xrNlVPOHFmVFpZWEJVQnho?=
 =?utf-8?B?OEJKdktVcDk5bTdwajdTazBpZnIzS21MSVVmN0tLU0RBNkZtSU9CaVhYNUxp?=
 =?utf-8?B?cVQ4Q1UwMkRaQ0NTVVZ4VHhtcEhwM2JHcnBJWFRCUkVYR0dXZXQ1SXd6U2FG?=
 =?utf-8?B?RFVWbDBUN1lDK2NKYmErUysvbXhhOVkvQ0lwa1JRMEJTcDZtV3QyYmFxdm9H?=
 =?utf-8?B?UFIxUmxLbndKaDdnYVB5bjhBUXBBc2xLaFB3cTRxMGpUUUJvaTljZUpYVVdE?=
 =?utf-8?B?RWxGZHhTTTgzUFprZzI0aERvQWwxKzkyU29WUzBBZ3ZCUjNNVUVJSisyb0NZ?=
 =?utf-8?B?b3pJeG5ubHFxZ1B3Witsczc5UW90aThOT05Ca0tFQzR5QS9MYWhoMHc4bU5q?=
 =?utf-8?B?RGQ5T29LeGRVZGFMcTNRWlBhTTZxWXBOQ004QXQyR01vMlRUcjF4eTlQeFdm?=
 =?utf-8?B?WjhjZVBmVGRYOGs2S2svRkZZOFFsTUp3ZnBoUFlSRnIxbXUxR293SWgrYXoz?=
 =?utf-8?B?THg3a0xMMk9oM1UvYmZsZHpESTh6N1FKNHFOaU5YOG0vb0ZTLzROTXdSc3cz?=
 =?utf-8?B?YWIrM2pqL0dzSjJLWUlDVHdCLzEwRmtxS0RTc1dLVWZhc1dYTDgvOXpYaEVa?=
 =?utf-8?B?S0hmTnZIUEpHWmhkNTVKK1ZpKzJXaXpLSldOc215OVNOWmNXNUVnOVkzQ1U5?=
 =?utf-8?B?R1RocTVzZGNDY2NDT1Bjd0VNVzBBc0dlSEhNMHErbWFobXFBYnRiM3FhRXNN?=
 =?utf-8?B?bXIybTFDRWtROCt0Q0VjWU5lelFZNGZPUUorS0VaWmF5SWZuS0VVVWdhaSs3?=
 =?utf-8?B?cVVISlhvMiswbGJybXh1YUlMQmVkQ1NNRkVHN3lZRHdNVlExUUNGSkpBMEQ2?=
 =?utf-8?B?clJGbU5LbGc1bjBFQUV4bUErRnV6MXMxcXdYMUJHOEFGM3NSTkdtbVFNMk9Q?=
 =?utf-8?B?U1paNGZhUCtZWXI4QVpOb0dNRlNKMDVIN1lRTEc3S0x5bUZLZm1nM1ZOOGlO?=
 =?utf-8?B?VTc3VVFnR1IyYVlubHR0eW9Bc1RmeEUrUzZXbXlaM2UxS1B1Vm5NZ2lORDM1?=
 =?utf-8?B?UWdOd2lhT0RYbXdEUDFMNFBoTUNDTm8vN1ZVZjM1d09yb3FqYjk5SlJ4cVZY?=
 =?utf-8?B?UmUya1d4NjdGaWJXWGk1cUF3WXZURE9xRzAzc0oxRSt0Ty9DamVuUHIxdm1W?=
 =?utf-8?B?dkFXRDdidFZaWDJBMWdZQkU1WG15a2dmRW05TGFOMHJNWmtrZm1BZ3NUOEhN?=
 =?utf-8?B?d2tHWjl0MlFKSUNWL1R6UXhhZ2VJQ3NvM2FZeXlpWGN4YVdYSkk3TGdkL09k?=
 =?utf-8?B?dkVpeExZY1hUYTRCcWtDUGgyNFhwanNnODdOb1J2QkhpN2FNTDVvZnNGcUJy?=
 =?utf-8?B?RGF6ODZ4M3dnUnlvdnd0RUxndzIwRmFtWEpqQWgwaWpGR3liUEpscjljQWJF?=
 =?utf-8?B?aE4zdloxbTFjekk3R1lwSzVKRnBCelhGVzRhOXp5V1NJS0dVay9HSUtJemV1?=
 =?utf-8?B?blR2UCtiTzZZNU94ZVRRckRqNDRCSVRjbWF3ZWZMVlREYmZyVzlLNGtXVVpx?=
 =?utf-8?Q?TiAcL6lYMbUuMraI=3D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: KDVNh/Vk+qTk0ns47yZR6wk2zC1D5d8Dm+3ntxEPkchM8ZzxkNUvD40JrYfkaNWVj62H99NFoU5yhWBUY//qGeKUf4lSxohoUG/AgjKmDcQ+FheRKJeD04y+nHowtSzNiWanfJX5KxC8EBcP5LhCfl3cnSdeSyMnsTJqpEMd6qwb8w0Kme7knkp03toi1WWwnqkf7kr4Rn4b/7ynocKl3bf1STNRyjoqbxic23PABjuSFVLMKfuft4nEHuMM6q1fKPhLredg4/MZOxsjzd8gQDbbuMDpwZ0GFFoNy1K9PHdgVTIK2oaz3yndbYxA4vzP5OnUQF8QX2feyAQgdGiAKg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MA9PR03MB672438.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6f506908-d219-491e-350b-08df5cd0f78c
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 06:34:28.5589 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: eeb8d0e8-3544-41d3-aac6-934c309faf5a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: dUjAhBFYfo3GWCX9HVyMKAjf/dhhkZO5Y2oDx9/0j9OFWTIcNa4LANyEYGKRNDnvANjKL3pw7PbyTImxtToDCQL6u6LEJxDilkPh2gMtWRI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR03MB8279
X-OriginatorOrg: infineon.com
X-Mailman-Approved-At: Fri, 18 Dec 2026 13:27:52 +0000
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
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgQmFzdGllbiwNCg0KPiBIaSBhbGwsDQo+IA0KPiBPbiAxMi8yLzI2IDQ6NTcgUE0sIEJhc3Rp
ZW4gQ3VydXRjaGV0IHdyb3RlOg0KPiA+IFNGRFAgcHJvdmlkZXMgZW5vdWdoIGluZm9ybWF0aW9u
IHRvIHN1Y2Nlc3NmdWxseSBpbml0aWFsaXplIGEgTk9SLWZsYXNoDQo+ID4gY2hpcC4gWWV0IGlm
IHRoZSBKRURFQyBJRCBvZiBhIE5PUi1mbGFzaCBpc24ndCBsaXN0ZWQgaW4gb25lIG9mIHRoZQ0K
PiA+IG1hbnVmYWN0dXJlciB0YWJsZXMsIGl0cyBpbml0aWFsaXphdGlvbiBmYWlscywgZXZlbiBp
ZiBpdCBjb250YWlucyBTRkRQDQo+ID4gdGFibGVzLg0KPiA+DQo+ID4gQWRkIGEgImdlbmVyaWMg
Zmxhc2giIHRvIGJlIHVzZWQgYXMgYSBmYWxsYmFjayB3aGVuIHRoZSBKRURFQyBJRCBpc24ndA0K
PiA+IHJlY29nbml6ZWQuIFRoZSBpbml0aWFsaXphdGlvbiB0aGVuIHJlbGllcyBvbmx5IG9uIHRo
ZSBTRkRQIHBhcnNpbmcuDQo+ID4NCj4gPiBBbHNvIGFkZCBzdXBwb3J0IGZvciBwYXJzaW5nIHRo
ZSBvcHRpb25hbCA0LUJ5dGVzIEFkZHJlc3MgSW5zdHJ1Y3Rpb24NCj4gPiBUYWJsZSB0byBiZSBh
YmxlIHRvIHN1cHBvcnQgZ2VuZXJpYyBmbGFzaCBiaWdnZXIgdGhhbiAxNiBNaUIuDQo+ID4NCj4g
PiBQYXRjaCAxIHRvIDMgcHJlcGFyZSB0aGUgaW50cm9kdWN0aW9uIG9mIHRoZSBnZW5lcmljIGZs
YXNoIHN1cHBvcnQuDQo+ID4gUGF0Y2ggNCBhZGRzIHRoZSBnZW5lcmljIGZsYXNoIHN1cHBvcnQN
Cj4gPiBQYXRjaCA1IGFkZHMgNEJBSVQgc3VwcG9ydA0KPiA+DQo+IEdlbnRsZSBwaW5nIGhlcmUg
OikNCj4gDQo+IEhhcyBhbnlvbmUgaGFkIGEgY2hhbmNlIHRvIHRha2UgYSBsb29rIGF0IHRoaXM/
DQo+IA0KU29ycnksIG5vdCB5ZXQsIGJ1dCBJJ2xsIHRha2Ugc29tZSB0aW1lIHRvIGxvb2sgaW50
byB0aGlzLg0KDQpUaGUgaWRlYSBvZiBnZW5lcmljIGZsYXNoIG11c3QgYmUgaW1wbGVtZW50ZWQg
dG8gcHJldmVudCB0aGUgSUQNCnRhYmxlIGZvcm0gZ3Jvd2luZyB0b28gbGFyZ2UuDQoNClRoYW5r
cyENClRha2FoaXJvDQoNCg==
