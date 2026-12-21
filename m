Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBD60606A31A
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 10:01:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=LklcKmgg;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=infineon.com header.i=@infineon.com header.a=rsa-sha256 header.s=IFXMAIL header.b=CamCLsW5;
	dkim=pass (1024-bit key) header.d=infineon.onmicrosoft.com header.i=@infineon.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-infineon-onmicrosoft-com header.b=Mfdp8Vh/
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4D17B606F0;
	Mon, 21 Dec 2026 10:01:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2TYx9r-EWP07; Mon, 21 Dec 2026 10:01:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org F28C6606FA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797847309;
	b=TWjaFYLrpjHx6KSEENgq0ahPOxp7us0pIROP3muwA3Br3qv4h9Ad7BjAfeWqKZQInb7n
	 w7V3Bs5zEFQKvHgvmwsCh70oZotmgKWUUR8fpy0aB2IwCK5/A4w9RJw70vSYcwVvdq+aj
	 FVMvI4SeeJEmiUu8/aiDw/0Ipvwh88JH77ggjxFaToiTAhXdWo/bpuCfv0tHpSPfnKYzS
	 7H1nf4+sp3P6Yx0TplE+ztiZ7FkaP99AWQv/q3vo8b+RbPrGD+7YkOdCUr25j8KxTMhL6
	 kQDaazCK91LSAYJlCWcMjgdSvHFgcKeqBi20sk/Dx/4jWba6jkSaaVdrpv8i4ivnaEQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797847309;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:Received:
	 DKIM-Signature:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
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
	bh=QBjFARHMH245+c92wY4lAfhzCsrK/1RRSI8B6nF7YuQ=;
	b=suCEskfrQDDjS2LBoETXTr288ARzCl15Ges3gigZ1VOdafUUtFIbT7geaWsUg7GhtjHC
	 kywRrvhG86oCOa6KrAsGnWWBGi1j/gRVdvpFcocIGTsdk2DFEIC6QfgCxAM/kXTGgj3LH
	 Trf4hKEOxBLu+dxNYBZYW688Ddw3CCHOHGhPg5+EBAI+QCCobqdMDG6MTiU9WGiIi9CA2
	 54FbvwNOkQFLO2wTsnZEHLD5C/5BzXzpeV45dDO3/f0zXbp2PlUtZrCTaBhqEBi0Xqyk4
	 hOw7fP6bb44fcTEJ0bgieICxrC0VnT/bP9nPkInWzcE4VLsoT9xpan7Xv0MLMd7lilQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797847309;
	bh=QBjFARHMH245+c92wY4lAfhzCsrK/1RRSI8B6nF7YuQ=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=LklcKmggOjmmYhimE8e7Hc/whM825XnZx/xrGumkvdrcvmpuRyVy2I8UfkB4LdHHK
	 loZDuMTDAe7JiWKFoqy4fsnqwoht/DjDE4mxYYGm/AsupLaG7Y9OPcl3Sgi6l1cIJK
	 ofkTvXtMdynvaUuiXPJQov6RfhEa+VEXyD1dCipr0Is1PY4NpBx8uyT+0JxMf5hyfE
	 cTJDJWpQWtp6vzwc8KHmPGVOPfyZrsnTkvp90UU5wiS6evIObWBmoy1EnNMwkejBOw
	 C1QePjutzkJNGtFpk9p3HqwvwrHulHnVxXnFftx6WXQNxxxrGBKQl07Ze+kHESOBp9
	 ak2rHkKpRStwg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id F28C6606FA;
	Mon, 21 Dec 2026 10:01:48 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 8372A105
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 08:51:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7509F40071
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 08:51:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VEq0jcKfELgB for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 08:51:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 503C14006F
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:18f0:1e00:4::4"
X-Greylist: delayed 65 seconds by postgrey-1.37 at util1.osuosl.org;
 Mon, 21 Dec 2026 08:51:12 UTC
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=infineon.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key, unprotected) header.d=infineon.com
 header.i=@infineon.com header.a=rsa-sha256 header.s=IFXMAIL header.b=CamCLsW5;
 dkim=pass (1024-bit key,
 unprotected) header.d=infineon.onmicrosoft.com
 header.i=@infineon.onmicrosoft.com header.a=rsa-sha256
 header.s=selector2-infineon-onmicrosoft-com header.b=Mfdp8Vh/
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a00:18f0:1e00:4::4;
 helo=smtp2.infineon.com; envelope-from=takahiro.kuwano@infineon.com;
 receiver=<UNKNOWN> 
Received: from smtp2.infineon.com (smtp2.infineon.com
 [IPv6:2a00:18f0:1e00:4::4])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 503C14006F
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 08:51:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
 d=infineon.com; i=@infineon.com; q=dns/txt; s=IFXMAIL;
 t=1797843073; x=1829379073;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=QBjFARHMH245+c92wY4lAfhzCsrK/1RRSI8B6nF7YuQ=;
 b=CamCLsW5uDGfMrW83hmYVBerOOS75vNOMrltl87LwZFmUuS4hCYb0MMK
 pgeP6cW+z/0YkKvnbvvb1Ycx2TmjpPdOYav9lq2NOJsfNXBKFwfAfxqst
 6e9BGeavRfsKOdS45kmU5KJdFDo0ymWUQlK2Gg3ozol+stjZt8tHfIIDw M=;
X-CSE-ConnectionGUID: 3LSOEcK4Qp6jRLXYG2KULw==
X-CSE-MsgGUID: Fazj1+GUTO2hoVHsHvJSTw==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="196850631"
X-IronPort-AV: E=Sophos;i="6.29,118,1794870000"; d="scan'208";a="196850631"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO MUCSE812.infineon.com) ([172.23.29.38])
 by smtp2.infineon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 09:50:04 +0100
Received: from MUCSE801.infineon.com (172.23.29.27) by MUCSE812.infineon.com
 (172.23.29.38) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 21 Dec
 2026 09:50:03 +0100
Received: from DMUCS0011.ifxdmz.net (10.32.24.69) by MUCSE801.infineon.com
 (172.23.29.27) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58 via Frontend
 Transport; Mon, 21 Dec 2026 09:50:03 +0100
Received: from DB3PR08CU002.outbound.protection.outlook.com (40.93.64.82) by
 ifxsmtp-edge.infineon.com (10.32.8.117) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 09:50:03 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=infineon.onmicrosoft.com; s=selector2-infineon-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QBjFARHMH245+c92wY4lAfhzCsrK/1RRSI8B6nF7YuQ=;
 b=Mfdp8Vh/+e5WZmjX7C0BHUbdakr5Nyb7bT+hZcJKkyumK1tZEIATHcBVLiLHa1DLEc4X2I3Vmi4ZyDk763Wq3Wukn8wSQPNs+VUDQGIx46KwB9rh1MBQ6mwvuVklPrHH/BcEQwhr3ECLJAiTmWf6fRy79qB0jpkiSZEoWsoHPvU=
Received: from MA9PR03MB672438.eurprd03.prod.outlook.com
 (2603:10a6:250:101::14) by GV2PR03MB9449.eurprd03.prod.outlook.com with HTTP
 via P2P; Mon, 21 Dec 2026 08:49:48 +0000
Received: from MA9PR03MB672438.eurprd03.prod.outlook.com
 ([fe80::bc79:b6b8:9e94:bb18]) by MA9PR03MB672438.eurprd03.prod.outlook.com
 ([fe80::bc79:b6b8:9e94:bb18%3]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 08:49:48 +0000
From: <Takahiro.Kuwano@infineon.com>
To: <bastien.curutchet@bootlin.com>, <u-boot@lists.u-boot-project.org>
CC: <thomas.petazzoni@bootlin.com>, <vigneshr@ti.com>, <trini@konsulko.com>,
 <aristo.chen@canonical.com>, <chengminglin@mxic.com.tw>,
 <linchengming884@gmail.com>, <alvinzhou@mxic.com.tw>,
 <Tudor.Ambarus@microchip.com>, <Cyrille.Pitchen@microchip.com>,
 <miquel.raynal@bootlin.com>
Subject: RE: [PATCH 3/5] mtd: spi-nor: add spi_nor_get_sfdp_header() helper
Thread-Topic: [PATCH 3/5] mtd: spi-nor: add spi_nor_get_sfdp_header() helper
Thread-Index: AQHdgnXgN75awQ6Jhkqg9OoOMJeRg7dnRCGA
Date: Mon, 21 Dec 2026 08:49:48 +0000
Message-ID: <MA9PR03MB672438F34E179FCA3CE51D26C193592@MA9PR03MB672438.eurprd03.prod.outlook.com>
References: <20261202-spi-nor-sfdp-v1-0-7da74b91566d@bootlin.com>
 <20261202-spi-nor-sfdp-v1-3-7da74b91566d@bootlin.com>
In-Reply-To: <20261202-spi-nor-sfdp-v1-3-7da74b91566d@bootlin.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=infineon.com;
x-ms-traffictypediagnostic: MA9PR03MB672438:EE_|GV2PR03MB9449:EE_
x-ms-publictraffictype: Email
client-request-id: e6611e44-63fc-4223-a60c-acd92524ae10
request-id: 92b64196-0031-46f5-fcea-08df5f3f5ec1
x-ms-office365-filtering-correlation-id: 92b64196-0031-46f5-fcea-08df5f3f5ec1
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|376014|7416014|1800799024|23010399003|4143699003|38070700021|11063799006|56012099006|18002099003|22082099003|6133799003|3023799007|10067099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|261026121527099003;
x-microsoft-antispam-message-info: oFmAWyS30Xb94xMdXZDWzyqps9/apTJJQuRqK5UAXPXeNZuIZqf1nfCTsvElp4TqQ/mL1iO9fwiZqpOGzCqEmT3+JuWprqu2qeJddWr2vuO7mw+u6mqfSe0NIaQhf4RUV61OjDkjahjB2PBXftcf9DcjC9LGApQqs1XJtCytGB/uLQi1nzQvRkINhgNYV4amkwmQefExmb3Jm0YGzT77hSLClXERjRhajaboDJ4VziqHaHiHQpirDaZNwz0MkkcYGa0hK4iPbli2plQmZd5kp/F36I84kKaHfSjDDhd1KM4ysLbYMAWIedJ6oAV+X8usNWz+tb+jEXcRQkrmxgFN26YA/8hYDo+vBx0KoVn0xxByjA72tOqjSJjXIFu0QPN0JFyWL2Y/8kTFZ6CQnszU1A99ir4uLrHDU1imn+VVvUr3g1T/5kgRL7RvcR0Ts3kyqXquzGWCJySc6AEd+Q7HTJLnUEHzeYsim4T/uU/0XfEpiUrXWU48UxcajSyVLNA3//KVmB4zLqZwJTJr0OXLhC0pnPQvLoYBsI+AIw/r/M61xY9kDKRzZLAT7X6gpPQidv7aZ0eaXku5jzR1V2J+5Y3+htXBOTr8AEtSuzxUVYEh1XA0eRR7zfE6WTiLF/HMHEi9Bz0bRB4+NE1ijpveayXM07FdCbIrMcMd3N1704lofS4VGKpy1qCpkLXIaKeqKyYy5q+PZMRR3QWRGFouDhFuf3iTec3emHYFPE+xT6s=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(7416014)(1800799024)(23010399003)(4143699003)(38070700021)(11063799006)(56012099006)(18002099003)(22082099003)(6133799003)(3023799007)(10067099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(261026121527099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?ZkxFWnJHWm5UUUMzbnJSaTF6b1BZQk5vc1hDc3JBS2VkYzBGYkZaTVFjRUZt?=
 =?utf-8?B?NnAxdEdoQnhCSnF1elZUNnVaVVkxSG1OZ0NFcEE1T2FvNGNEZkdFTnp4VTBk?=
 =?utf-8?B?V1M1azFkRzlndmFXWGhta2lxc1BmMzk0cnErT2U3ZVhkUkFJV2FhTGtSbkpE?=
 =?utf-8?B?Sm1UYWJwcUdVOTZKTksveFQwSFpUVVMrd0t4Szh4amloSXlTYlhjMU5LOEYr?=
 =?utf-8?B?ZjhrT0lQanZrMlhzRGhNNVFWZGVocU1pZ2w2Y1Zieml5SUxvcHhGZVozLzNO?=
 =?utf-8?B?TndsUGYvbW5RcEM1WXhTeXlTUFBWeGRVYWQxVmpWSSt6ZWlIbUxKM0ltTjNU?=
 =?utf-8?B?TVJ1NjRjWlhLVVJSNUoweVVIL2NaaUdvWFBaemZwdndaTnhZS3RpYlM0bS9z?=
 =?utf-8?B?N1krRU5XY0VmYnhEZGJhZXhaUDk4ek5iQUk3a1lEenRpeTJqcjJ2OXJGeElP?=
 =?utf-8?B?QnVYai9zbHNJYmVsTVVkdEdxUkNhNXplSXpVL2p4OWlldnpjQklMTjM1RDVw?=
 =?utf-8?B?S2Q5RmFsYkF4VytVVm0zWEdrZEdMK044WnFHd1pWZDdtQXpTZytERjJYY0tv?=
 =?utf-8?B?SmsvazlxMTlXQzB3Z2pJTHdwM2hoeFl5bzVjSXR2S2dJMmVjak5NRmRKckhs?=
 =?utf-8?B?SUYvTjlHOFlzZjRGcE5iV2dKUVVEb29HQkF1NVhzVCtTSDJ6a3VMQnZ6WGZQ?=
 =?utf-8?B?V1JuUEwwc0tSTGNHeUFDbG5TY2Y2ZVNmQWoxcVhpWkdheEtWTHBMSE9EUGJt?=
 =?utf-8?B?VThBT0VLZnhBcjVUQzRhUVI3bWtIQk9qa3hnMEIxM25MRDI4VXArZFdkZ1Ru?=
 =?utf-8?B?QWJFV0JaWm9FUUhCbUZHdDg2ZkFVN3Y0K1hMSlhOeHdDTFhQcTVZcU5xdDB5?=
 =?utf-8?B?TzBmbjRxUFZKRFlxNnpjeGZtQlQzZWJBMFVXWkowU2VLdDBzTGFWOUhQMEdE?=
 =?utf-8?B?MkFxTHlyd1Rmc3VzcWZ6S2xVOVExMG16dGlxZXN3OW1ZOHl1N3NOVktwbU00?=
 =?utf-8?B?Vk5mRjY5Y1RlQ0JqMkJRcURlOVhuNFd5cVlIL2FpdS82L0tnZ0x0OGdMN2RW?=
 =?utf-8?B?eTEyb2xmNUY4bjdycEMyeHVPckl4eGt3RkVtNFQ1WjlEdTFFVzBSSUtSMlQ3?=
 =?utf-8?B?alI2dSswaVlwSENBNmxlSUVRbzR2Wnc3TE9YWUFRNWphRnc5YmVIeVlUZmVG?=
 =?utf-8?B?ZUpjOHhtUHZFOXowb0lFQzBRbXFBcVRTMEJhOVZBaTFhaC9OZ3U1b2dSekh1?=
 =?utf-8?B?eXltNUFzMW9hbXJqY20xY1VhRHA1dGRGcXZpNGg2c004VElGc1FjME1IZTZB?=
 =?utf-8?B?bHp0YTEwZkRyUkxHdk9zYysyaVVWVURYVXpzVlRaM3Z1ZkJTSmtyemM1ZXhj?=
 =?utf-8?B?RmU5bDVDRVVYMTMxN05LUFoxLzU3VWlrcy9YYUpZM2gwZTRlVzN3a0xBQTAz?=
 =?utf-8?B?NzgzcVQycWloV2dkWU5kZmhhOURMSy9nTG9TMitLZlhVamRXdmQ0UnhaeFZG?=
 =?utf-8?B?MXp1Qm95dTlqQzc4RTQrYTk2eWtDZHVwYUlqYmJLRXFWN0t3OFVYSjF3ZmRC?=
 =?utf-8?B?eXA2eFQxQTFUbHlKL2phWW8zVCs0azRxTnJqMlJiVW9DMG52UkgwU0Z3SEg4?=
 =?utf-8?B?TFdSYWFxek51SnNPQXlsMzd6bkdOS3EzK3A3TEI2dGswSHdYMlI4SWJxUTFP?=
 =?utf-8?B?T2YrdFJCM0FuNUJjbkpxQTBTdXc1M01CRGxzSjhmM21kNlRuejZMRi9xUmsx?=
 =?utf-8?B?cDhMSGVuYVc0RjBvOFhIMXd2RU1QaDc5cmQrdUFOUzU4azB3a1JCbHl0TVcy?=
 =?utf-8?B?eXFZNkxWZ21aemlqZ2VqSS9LRlA0L0F3N04wWk1DYkY4L1B2SlEyZDNHUWYv?=
 =?utf-8?B?L2FYRlFiUitRZVQxeVdpSTFEd25EM0Y5SmdwR01UQUtveGducHVFVXhKYnc5?=
 =?utf-8?B?SU0wem9WRDR0YThPbVNiaWloOGRBT0Y3NkFLZmJJc0tqOG15a29hQkxvODhC?=
 =?utf-8?B?Q24vaDA5TDBVdERFOFNtTlp0aVZ0MVhBdFRHdnpURmRPY0JZM0pvMUx6azFr?=
 =?utf-8?B?SWd1M2JCNmVqbHl1VkJuaUp3TjVSR3VSa0lFc3hNN0ErRlhMSSt5M2F5VTRN?=
 =?utf-8?B?UTNaUlBtaWt6bTR2KzI5TnpyTU14dDl2WElYWDNFcnVwc09OQ3JwRjdIRW9t?=
 =?utf-8?B?OWU1RXIyc25LWDRxbVp3NmNId0QxaElMNHBMczNwUVY0VDEydnE1NlRUaE0y?=
 =?utf-8?B?ZW5yMDhzcUFjN1hsOGFyZ0NnemdONHVjZUNPMElkb2MwY3lFRHlSQTVVZVZP?=
 =?utf-8?B?N0UzQ0N2bzVlTlNzbHI2ZWN1WXI4R2JRVHFHT3NndTdxNDc4dmhYTUFPeWM4?=
 =?utf-8?Q?IUu0AAmFOgPTC12U=3D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: YPyQa1hLcd2hYwUmMH1pgHq61BUywPXTSRzhUCMiclhtRFiG+MlRZmMym/r36xuWuSeKtLBb6LvoI8hD1YsD4Ui98ta9UZj6ASuuEOJGS6Lxt4zpHs+16j6SLHzFuZPdJR4ze5ynkE10tZkLaNzttS3PSuquA0uToNEFgrib9j6C9zXJiMThIMvywUsnuu9H2sENKTKGFyRMjxjDWwsvZg3ssET7+jjGO5x9lWpvh0amIvViYJIKNiQkhIp87jeCk0EDGJkIm6y7dtrVJUVnYkxo3uzCAAC2mAXosyJ9J3t5comzGjnnuIRsjfXuV3Ma8nl8AMwnji2ub8fVqeKO8w==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MA9PR03MB672438.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 92b64196-0031-46f5-fcea-08df5f3f5ec1
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 08:49:48.6757 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: eeb8d0e8-3544-41d3-aac6-934c309faf5a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 1iYBqY07Q+ZY+FwNhPsahxWvRfK/J5E9uyloVHIyO2NLaycujly9gESkk/WYiGsP5bNo9u22XzA4DKKbZ5ecFXM2eI3HQxDsTuOu2Ts6xoU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR03MB9449
X-OriginatorOrg: infineon.com
X-Mailman-Approved-At: Mon, 21 Dec 2026 10:01:21 +0000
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgQmFzdGllbiwNCg0KPiBUaGUgZmlyc3Qgc3RlcCBvZiB0aGUgU0ZEUCBwYXJzaW5nIGlzIHRv
IGdldCB0aGUgU0ZEUCBoZWFkZXIgYW5kIGNoZWNrDQo+IGl0cyB2YWxpZGl0eS4gSW4gb3JkZXIg
dG8gYWRkIHN1cHBvcnQgZm9yIGEgZ2VuZXJpYyBOT1IgdXNpbmcgb25seSBTRkRQDQo+IGZvciB0
aGUgaW5pdGlhbGl6YXRpb24sIHdlJ2xsIG5lZWQgdG8gZG8gdGhpcyBlYXJsaWVyIGluIHRoZQ0K
PiBpbml0aWFsaXphdGlvbiBwcm9jZXNzLg0KPiANCj4gRXh0cmFjdCB0aGlzIFNGRFAgaGVhZGVy
IGNoZWNrIGluIGEgZGVkaWNhdGVkIGhlbHBlciB0aGF0IHdpbGwgYmUgdXNlZA0KPiBpbiB1cGNv
bWluZyBwYXRjaGVzLg0KPiANCj4gU2lnbmVkLW9mZi1ieTogQmFzdGllbiBDdXJ1dGNoZXQgPGJh
c3RpZW4uY3VydXRjaGV0QGJvb3RsaW4uY29tPg0KPiAtLS0NCj4gIGRyaXZlcnMvbXRkL3NwaS9z
Zl9pbnRlcm5hbC5oIHwgIDcgKysrKysrKw0KPiAgZHJpdmVycy9tdGQvc3BpL3NmZHAuYyAgICAg
ICAgfCAzOSArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKy0tLS0tLS0NCj4gIDIgZmls
ZXMgY2hhbmdlZCwgMzkgaW5zZXJ0aW9ucygrKSwgNyBkZWxldGlvbnMoLSkNCj4gDQo+IGRpZmYg
LS1naXQgYS9kcml2ZXJzL210ZC9zcGkvc2ZfaW50ZXJuYWwuaCBiL2RyaXZlcnMvbXRkL3NwaS9z
Zl9pbnRlcm5hbC5oDQo+IGluZGV4IGVmMTYzMTIyZTYxLi5mMTRiYjI4NWYwNCAxMDA2NDQNCj4g
LS0tIGEvZHJpdmVycy9tdGQvc3BpL3NmX2ludGVybmFsLmgNCj4gKysrIGIvZHJpdmVycy9tdGQv
c3BpL3NmX2ludGVybmFsLmgNCj4gQEAgLTE5MywxMiArMTkzLDE5IEBAIHN0YXRpYyBpbmxpbmUg
dm9pZCBzcGlfZmxhc2hfbXRkX3VucmVnaXN0ZXIoc3RydWN0IHNwaV9mbGFzaCAqZmxhc2gpDQo+
ICAjaWYgQ09ORklHX0lTX0VOQUJMRUQoU1BJX0ZMQVNIX1NGRFBfU1VQUE9SVCkNCj4gIGludCBz
cGlfbm9yX3BhcnNlX3NmZHAoc3RydWN0IHNwaV9ub3IgKm5vciwNCj4gICAgICAgICAgICAgICAg
ICAgICAgICBzdHJ1Y3Qgc3BpX25vcl9mbGFzaF9wYXJhbWV0ZXIgKnBhcmFtcyk7DQo+ICtpbnQg
c3BpX25vcl9nZXRfc2ZkcF9oZWFkZXIoc3RydWN0IHNwaV9ub3IgKm5vciwgc3RydWN0IHNmZHBf
aGVhZGVyICpoZWFkZXIpOw0KPiAgI2Vsc2UNCj4gIHN0YXRpYyBpbmxpbmUgaW50IHNwaV9ub3Jf
cGFyc2Vfc2ZkcChzdHJ1Y3Qgc3BpX25vciAqbm9yLA0KPiAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgc3RydWN0IHNwaV9ub3JfZmxhc2hfcGFyYW1ldGVyICpwYXJhbXMpDQo+
ICB7DQo+ICAgICAgICAgcmV0dXJuIC1FSU5WQUw7DQo+ICB9DQo+ICsNCj4gK3N0YXRpYyBpbmxp
bmUgaW50IHNwaV9ub3JfZ2V0X3NmZHBfaGVhZGVyKHN0cnVjdCBzcGlfbm9yICpub3IsDQo+ICsg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHN0cnVjdCBzZmRwX2hlYWRl
ciAqaGVhZGVyKQ0KPiArew0KPiArICAgICAgIHJldHVybiAtRUlOVkFMOw0KPiArfQ0KPiAgI2Vu
ZGlmDQo+IA0KPiAgI2lmICFDT05GSUdfSVNfRU5BQkxFRChTUElfRkxBU0hfVElOWSkNCj4gZGlm
ZiAtLWdpdCBhL2RyaXZlcnMvbXRkL3NwaS9zZmRwLmMgYi9kcml2ZXJzL210ZC9zcGkvc2ZkcC5j
DQo+IGluZGV4IGUwYmM2ZGRiNDQ0Li4xNTk4ODgwYjI5NyAxMDA2NDQNCj4gLS0tIGEvZHJpdmVy
cy9tdGQvc3BpL3NmZHAuYw0KPiArKysgYi9kcml2ZXJzL210ZC9zcGkvc2ZkcC5jDQo+IEBAIC01
ODcsNiArNTg3LDM2IEBAIG91dDoNCj4gICAgICAgICByZXR1cm4gcmV0Ow0KPiAgfQ0KPiANCj4g
Ky8qKg0KPiArICogc3BpX25vcl9nZXRfc2ZkcF9oZWFkZXIoKSAtIGV4dHJhY3QgU0ZEUCBoZWFk
ZXINCj4gKyAqIEBub3I6ICAgICAgIHBvaW50ZXIgdG8gYSAnc3RydWN0IHNwaV9ub3InDQo+ICsg
KiBAaGVhZGVyOiAgICBwb2ludGVyIHRvIGEgJ3N0cnVjdCBzZmRwX2hlYWRlcicNCj4gKyAqDQo+
ICsgKiBVc2VkIHRvIGRldGVjdCBpZiB0aGUgZmxhc2ggc3VwcG9ydHMgdGhlIFJEU0ZEUCBjb21t
YW5kIGFzIHdlbGwgYXMgdGhlDQo+ICsgKiBwcmVzZW5jZSBvZiBhIHZhbGlkIFNGRFAgdGFibGUu
DQo+ICsgKg0KPiArICogUmV0dXJuOiAwIG9uIHN1Y2Nlc3MsIC1lcnJubyBvdGhlcndpc2UuDQo+
ICsgKi8NCj4gK2ludCBzcGlfbm9yX2dldF9zZmRwX2hlYWRlcihzdHJ1Y3Qgc3BpX25vciAqbm9y
LCBzdHJ1Y3Qgc2ZkcF9oZWFkZXIgKmhlYWRlcikNCj4gK3sNCj4gKyAgICAgICBpbnQgZXJyOw0K
PiArDQo+ICsgICAgICAgLyogR2V0IHRoZSBTRkRQIGhlYWRlci4gKi8NCj4gKyAgICAgICBlcnIg
PSBzcGlfbm9yX3JlYWRfc2ZkcF9kbWFfdW5zYWZlKG5vciwgMCwgc2l6ZW9mKHN0cnVjdCBzZmRw
X2hlYWRlciksIGhlYWRlcik7DQo+ICsgICAgICAgaWYgKGVyciA8IDApDQo+ICsgICAgICAgICAg
ICAgICByZXR1cm4gZXJyOw0KPiArDQo+ICsgICAgICAgLyogQ2hlY2sgdGhlIFNGRFAgaGVhZGVy
IHZlcnNpb24uICovDQo+ICsgICAgICAgaWYgKGxlMzJfdG9fY3B1KGhlYWRlci0+c2lnbmF0dXJl
KSAhPSBTRkRQX1NJR05BVFVSRSB8fA0KPiArICAgICAgICAgICBoZWFkZXItPm1ham9yICE9IFNG
RFBfSkVTRDIxNl9NQUpPUikgew0KPiArICAgICAgICAgICAgICAgcHJpbnRmKCJcdCBpbnZhbGlk
IHNpZ25hdHVyZSA6ICV4IChtYWpvciAleClcbiIsIGxlMzJfdG9fY3B1KGhlYWRlci0+c2lnbmF0
dXJlKSwNCj4gKyAgICAgICAgICAgICAgICAgICAgICBoZWFkZXItPm1ham9yKTsNCj4gKyAgICAg
ICAgICAgICAgIHJldHVybiAtRUlOVkFMOw0KPiArICAgICAgIH0NCj4gKw0KPiArICAgICAgIHJl
dHVybiAwOw0KPiArfQ0KPiArDQoNCkluIExpbnV4LCB0aGUgaGVscGVyIGlzIG5hbWVkIGFzIHNw
aV9ub3JfY2hlY2tfc2ZkcF9zaWduYXR1cmUoKS4gQXMgdGhlIG5hbWUNCnN1Z2dlc3RzLCBpdCBq
dXN0IGNoZWNrcyBTRkRQIHNpZ25hdHVyZS4gSXMgdGhlcmUgYSBwYXJ0aWN1bGFyIHJlYXNvbiBu
b3QgdG8NCmZvbGxvdyB0aGF0IHdheT8gDQoNCj4gIC8qKg0KPiAgICogc3BpX25vcl9wYXJzZV9z
ZmRwKCkgLSBwYXJzZSB0aGUgU2VyaWFsIEZsYXNoIERpc2NvdmVyYWJsZSBQYXJhbWV0ZXJzLg0K
PiAgICogQG5vcjogICAgICAgICAgICAgICBwb2ludGVyIHRvIGEgJ3N0cnVjdCBzcGlfbm9yJw0K
PiBAQCAtNjExLDE1ICs2NDEsMTAgQEAgaW50IHNwaV9ub3JfcGFyc2Vfc2ZkcChzdHJ1Y3Qgc3Bp
X25vciAqbm9yLA0KPiAgICAgICAgIGludCBpLCBlcnI7DQo+IA0KPiAgICAgICAgIC8qIEdldCB0
aGUgU0ZEUCBoZWFkZXIuICovDQo+IC0gICAgICAgZXJyID0gc3BpX25vcl9yZWFkX3NmZHBfZG1h
X3Vuc2FmZShub3IsIDAsIHNpemVvZihoZWFkZXIpLCAmaGVhZGVyKTsNCj4gLSAgICAgICBpZiAo
ZXJyIDwgMCkNCj4gKyAgICAgICBlcnIgPSBzcGlfbm9yX2dldF9zZmRwX2hlYWRlcihub3IsICZo
ZWFkZXIpOw0KPiArICAgICAgIGlmIChlcnIpDQo+ICAgICAgICAgICAgICAgICByZXR1cm4gZXJy
Ow0KPiANCj4gLSAgICAgICAvKiBDaGVjayB0aGUgU0ZEUCBoZWFkZXIgdmVyc2lvbi4gKi8NCj4g
LSAgICAgICBpZiAobGUzMl90b19jcHUoaGVhZGVyLnNpZ25hdHVyZSkgIT0gU0ZEUF9TSUdOQVRV
UkUgfHwNCj4gLSAgICAgICAgICAgaGVhZGVyLm1ham9yICE9IFNGRFBfSkVTRDIxNl9NQUpPUikN
Cj4gLSAgICAgICAgICAgICAgIHJldHVybiAtRUlOVkFMOw0KPiAtDQo+ICAgICAgICAgLyoNCj4g
ICAgICAgICAgKiBWZXJpZnkgdGhhdCB0aGUgZmlyc3QgYW5kIG9ubHkgbWFuZGF0b3J5IHBhcmFt
ZXRlciBoZWFkZXIgaXMgYQ0KPiAgICAgICAgICAqIEJhc2ljIEZsYXNoIFBhcmFtZXRlciBUYWJs
ZSBoZWFkZXIgYXMgc3BlY2lmaWVkIGluIEpFU0QyMTYuDQo+IA0KPiAtLQ0KPiAyLjU2LjENCg0K
VGhhbmtzLA0KVGFrYWhpcm8NCg0K
