Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D499606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 11:31:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=KZfp7iOz;
	dkim=pass (1024-bit key) header.d=ADALogics2.onmicrosoft.com header.i=@ADALogics2.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-ADALogics2-onmicrosoft-com header.b=Tbu+gsDv
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 00DDC40EC4;
	Wed, 16 Dec 2026 11:31:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id k3u61mmXY7Xk; Wed, 16 Dec 2026 11:31:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1FE2B40F35
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797420693;
	b=QPH9eHWpJK8B78/XDRdu0na/uDp8XEvPhAF1dPs3AN6s7c3oxg9J+rST+HNjRVpVtZw+
	 6hZGETB3HtyHsISBFglz7NdrUwuOTYJDy6O5tpYvTXEEB9TcLtGypL98YrW/aqqwVr7tV
	 WTIJNOMjw3Kx2xMVyygxWldP+H5OJNZ6qpJ8NW1I+jHD+BmvWSR+dyxf5cLeaGNcs2Bb/
	 U/vzCDjEgsuQ+w5KD6pE32L9mnzh8el48DcKa4XhS69uNo7jwOmSzFWQS+anf0Vpk3VSn
	 NYu1wQ9/uuZxiyWsdkQIiPqmGovNjyCX/vgsJvRtIhBh1yrBQ9uzDLzJfDJwzjGIsLA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797420693;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:
	 x-ms-exchange-antispam-messagedata-1:Content-Type:MIME-Version:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=5eSkhegaKbSXyGRZClAqKi26p85/LM+FAXaj0A5Qp9Q=;
	b=MqBkcqFBhtUjShwigbqD0Oi9WskX6QYJFQoN3n1d6i7wKytOH/JrX8t775/fQZHLH8G+
	 Owcj+YAIkZ3hW6swxl65zmh5oxo+WfvxmlAJjX+2YTCfI/U2vxbXlXyyos8qTuq7NcgZC
	 hDuVK/M/jKAgqszDZIMXgnpV5jSfyJZ2RI9zt1jBHVUZXFY3oHtR03X2rjt6gZ1oSNhzA
	 3K/o6zWqcGoeZH13jnUYlckqRINPsjl26MVjIXR7IFQhCfr04Qi7cAQ8PU5m4DkJntYhQ
	 YAUrho05efDICy16wtWCWV0Bi0EZpNMOeVtJb3h5zMCvjB4jvmGlNAaYqZ52oNzlS1A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=none header.from=Adalogics.com;
	dkim=pass header.d=ADALogics2.onmicrosoft.com header.i=@ADALogics2.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-ADALogics2-onmicrosoft-com header.b=Tbu+gsDv;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797420693;
	bh=5eSkhegaKbSXyGRZClAqKi26p85/LM+FAXaj0A5Qp9Q=;
	h=From:To:CC:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=KZfp7iOzg3V7k6GrmV3/VNrGaKjUdnN6WnUGNYPvqxsy/lpQvyFPbNkRbN8ndqCCG
	 3QBrbT50oFZeM39liIgiWahKsETnuHJjb7d7wPyOVo6AFs6OuvH7jjy/OjA1Q33oB2
	 JMCdUpvegATTGpT16sen9cMaqdXkwkLtvZu9NfnNSz2krap8DLcLFjXtLjpj35/Efo
	 l8fYJ+4Rq5FWvuJfe5cySGFdIhVdstxi+6TOEDhKBUXoq5YtqvM0FlhlGY32cRiAk8
	 5JascFkUxNhG4jVnG48gXFuGwVPlrSivw/yI8Hv6QgGbRfYJZj7vRIr59OM99DXLGb
	 Rca0ZB37ovS3Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1FE2B40F35;
	Wed, 16 Dec 2026 11:31:33 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id BCC72111
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:14:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id AC4B040DB8
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:14:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PW1hdIFcHJML for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 09:14:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6218A40DB1
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c206::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c206::1;
 helo=cwxp265cu008.outbound.protection.outlook.com;
 envelope-from=stephan@adalogics.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=Adalogics.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=ADALogics2.onmicrosoft.com
 header.i=@ADALogics2.onmicrosoft.com header.a=rsa-sha256
 header.s=selector2-ADALogics2-onmicrosoft-com header.b=Tbu+gsDv
Received: from CWXP265CU008.outbound.protection.outlook.com
 (mail-ukwestazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c206::1])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 6218A40DB1
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:14:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ADALogics2.onmicrosoft.com; s=selector2-ADALogics2-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5eSkhegaKbSXyGRZClAqKi26p85/LM+FAXaj0A5Qp9Q=;
 b=Tbu+gsDv2HPVacxlZ8Bq9Zk17RrwskKl8eYvAScth1hjSR0OVF+ehuEYe/H2ohj3y2Wqgz87Mlwj2XBJMWM+4BuwjY1U5baUMgvpw1tA7OTvO9yIjdLUP3w8RUTUX39yuzL1E6mo5uyj4kIiy8FSswYfgqnCvkxfZbW30aQnPlI=
Received: from LNXP123MB2075.GBRP123.PROD.OUTLOOK.COM (2603:10a6:600:da::18)
 by CW1P123MB7904.GBRP123.PROD.OUTLOOK.COM (2603:10a6:400:249::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 09:14:47 +0000
Received: from LNXP123MB2075.GBRP123.PROD.OUTLOOK.COM
 ([fe80::4fc6:6155:6a5b:ab31]) by LNXP123MB2075.GBRP123.PROD.OUTLOOK.COM
 ([fe80::4fc6:6155:6a5b:ab31%6]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 09:14:47 +0000
From: Stephan Lipp <Stephan@Adalogics.com>
To: "u-boot@lists.u-boot-project.org" <u-boot@lists.u-boot-project.org>
CC: David Korczynski <David@Adalogics.com>, Adam Korczynski
 <Adam@Adalogics.com>, Security-cvd <security-cvd@anthropic.com>,
 "mkorpershoek@kernel.org" <mkorpershoek@kernel.org>, "glaroque@baylibre.com"
 <glaroque@baylibre.com>, "trini@konsulko.com" <trini@konsulko.com>
Subject: fastboot `oem partconf`/`oem bootbus` command injection via
 unsanitized parameter (ANT-2026-CB03SYXD)
Thread-Topic: fastboot `oem partconf`/`oem bootbus` command injection via
 unsanitized parameter (ANT-2026-CB03SYXD)
Thread-Index: AQHdjT2wotuymg3ixEukId+cJFAbnw==
Date: Wed, 16 Dec 2026 09:14:47 +0000
Message-ID: <LNXP123MB2075EFBF7A95E39FFD159BD6B95E2@LNXP123MB2075.GBRP123.PROD.OUTLOOK.COM>
Accept-Language: de-DE, en-US
Content-Language: de-DE
X-MS-Has-Attach: yes
X-MS-TNEF-Correlator: 
msip_labels: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=Adalogics.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LNXP123MB2075:EE_|CW1P123MB7904:EE_
x-ms-office365-filtering-correlation-id: a59855b6-0d74-481f-2d9d-08df5b5507df
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|10070799003|6049299003|376014|1800799024|23010399003|366016|261009221227099003|5023799004|8096899003|56012099006|261009223327099003|261009223027099003|261009220027099003|6133799003|3023799007|4053099003|261009221727099003|38070700021|18002099003|261102123227099003|261028144727099003|261022105027099003|261021123027099003|261022075727099003|261026121527099003|261021121427099003|261026140227099003|10067099003;
x-microsoft-antispam-message-info: 7bBVMh4GbrnyhfhEjghb3S18JC958S8utn3FKySKi+Tc1vwR/cUeu4lkAxTQusHNXW9J0tsg0+h9ZFS+8zJWYiOsvN4V3RYOb6vFnXAkyDLbXhbiL8qvPiefNMtN5EYkp1tb7fBjQuaRaUVzdPn/RnATMnKbiim7RR1MaFYCMDzLYIlEyUc5V8BymepELyBgpzLE/hLN0Hg20wqD6vHLQUkAkINwXT17V9Gazb242yIH5q4drUQXDo10HC9sxJBmd4E6aWdVCnKIvGuZD/wkPsa9VluvC5RzwnqiDk1c2mE4RgLTsR/+CYy0GPynDPoyvPaApejVlfUjlEzgJQ1Vj7KvqKHuLPs6lZ2ZCqh4xb9JFei12gPXSGVnK3LU59nzGx59Dxoyg8hbVHGyUL0bUVz1aEAijD9e5FV3Q2oJA1sHTL/FmcvDGR0w+zMq3mZK7OZZZ51053GGbtWqAboxZ3n46Vsmze8lLPrMq+l1yhgI03xqYOO7osxX5hSrOoJszh7tGU2qMrGv99HnIW2v+aRvrxYDCty/iKeKs7eZVsggiI9KvBr4jbya2FDDdP7/cIXcL8RojyI5NainQnsE+2DV1jkePmN10SzuAb7FBCTW7dfgdVM/JioL05RE+Lqw
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:zh-tw; SCL:1;
 SRV:; IPV:NLI; SFV:NSPM; H:LNXP123MB2075.GBRP123.PROD.OUTLOOK.COM; PTR:;
 CAT:NONE;
 SFS:(13230040)(10070799003)(6049299003)(376014)(1800799024)(23010399003)(366016)(261009221227099003)(5023799004)(8096899003)(56012099006)(261009223327099003)(261009223027099003)(261009220027099003)(6133799003)(3023799007)(4053099003)(261009221727099003)(38070700021)(18002099003)(261102123227099003)(261028144727099003)(261022105027099003)(261021123027099003)(261022075727099003)(261026121527099003)(261021121427099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0: =?big5?B?VFZGQTB4UjNWMzZmV1YxWS9idktrUkc0T3k3R05iWVVaUXlJdmdpWk9WVU9JMXZW?=
 =?big5?B?U2pJaTl5T3lJQkREbmEwWldUeDdjTVhOMWF3TStkcnJKTCtENnpSUFhhanozZy9s?=
 =?big5?B?RElzVjlTWmpXZXJVOGloTWVCY2xmVENBb29ucGtQRSs4NGJUOTB2c1FXZ1RWenM4?=
 =?big5?B?MHU2MEZzZHFHRFdINGIvZng4YUZYTjhMWmN4TVE0cXdIQ2dxRFQvTE9EeWNZRDFq?=
 =?big5?B?OUFDS0JWNWpBOTlYMDAyNDJveXozQURraG9YTWpVQnEydWZEQ2szTEUvcGVWUmxY?=
 =?big5?B?MUh0Z2ZVUHBuRUR4VU9rR3dTb0xDTm50dFArSDFpQjEzZnNwd1JVREJseUdrdzVH?=
 =?big5?B?dUsvaTR5SDRPNU5NU3pHT2VWTkpDdVNnakJteW9zZGdYNk5VNi9lZFFUWmNwR0Zy?=
 =?big5?B?eG43UllBYzk2UitueVNHM241N1g5MVlnc1dUMHJESU10Sm9FT0hrMW11OXByNlEy?=
 =?big5?B?dnFGdHN0VzJKazUvV3lYdkQ2cHliZUl6dTZTVE53YWIzZ2NkR2xjaGFmTlhrZHpN?=
 =?big5?B?NGtzZmdKSTliaG0ra1c5SXBJM0Z4bi9kR1dXcFVySWJBSEh5Z0FVWCtqYXNTczJJ?=
 =?big5?B?VU94MGtYa2hRSndaaThEaW9ERW9DQ2VhMUJ2V2s2LzN1ci9hVXdpQ1pGTE5GaFNk?=
 =?big5?B?bk52dXFEWGlhYUNjT0g2T3h5WnhrakhwOGNRbmFqc3BaaWdaODRRck1MMWRscmFi?=
 =?big5?B?Qm8yMjNsMWMrb3lJM0NyU2gvYzJNUmpmdmJ3T2kvVWFyRTdzWVdzb2tLOEFOMFBQ?=
 =?big5?B?WnVTbnJjeU0vWTF5c0JtZFkxdmhncFJRd01RbEdyS1lsQ2FFenZEeDFmOUZweUZ1?=
 =?big5?B?TlhkMUlHdHB6NXJsYXo2d0tCVGF6RE9pOEtxTkRFcndXQVhpOEljQTAzMWZkTzcr?=
 =?big5?B?THFPWXBicEJNR1hwQ2dJaDZqalZHVFl5Y0tHa1p6cHhZaUt0OFdyTzE4Z0F3NlFL?=
 =?big5?B?aEcxMzRjeHAzL3hlQUVKZnBFOEc3WnU1TzB3SVFpMzYranhRZW11U1FwalBLUXlG?=
 =?big5?B?UUpuMVpHWTR0aEMvNmF1SWp0Mmk2ZE9Bc2NQaDNrWWJEZm12clh5UUh2WTYwQitQ?=
 =?big5?B?ZzV5LzFTaENBM2E4UWpWeVpNRzVrVFBvc1JaVXMyWWFOcXhLb1RPVWV3RnlSckJq?=
 =?big5?B?WktNY0d2ZGphRWhWTGxxbVFZSHZmTXFPZmFDM251a0JiaVVWR2EvNUQ4N3BxTy9z?=
 =?big5?B?TWg4OHkzOUVFUDM4ait4czM2aTFtSjF1WXE3aUhRL0w2cUNGclBjYzNKREVBWnZR?=
 =?big5?B?RXNaU1Nhd0ZLYVl4TFZlYWRJcFlOY3F1ZkU5WU9HTXhXZEJPWjdVVGNIV3M2RTh1?=
 =?big5?B?SEJaWkFSWTFmOFpWam41U2pheVd0SEUzN2hyb0I2TjQ1eDAxdWxhcTlEcDB6SmhG?=
 =?big5?B?Ym9FTjVCNU9VckR6T2lIODhibzNYK0J5TmVrWnBtUU9KQ2gvQm5rK0NTUExMTm5T?=
 =?big5?B?MlNtdldtVXl2RmdxVEhETW1zUk9rUThGa2IraFNzNk9rdmU5NWUrbmsxRVRieU9L?=
 =?big5?B?cS9LS2V2MFlSWU1sejcwME9LWmFveXBWZVlIOWlndEdYeEpIR2ZhTjFhbHY2R2Jy?=
 =?big5?B?WUxacksySnhkZCtHdW5GTU4xb3NXS2hneXdlTXYza3dZNFpvb0I3RFpwVk9sQ3c0?=
 =?big5?B?R0NiSmdTd01lb2ZJWWdKeDQ0TVdlb3VPS21sRktEV2JFa1Z1bTlkb3FDSFZrVytx?=
 =?big5?B?ZUdaWHUwb21jbkllOGtCV284VUFHWWVzd3R2VWlKZlYxMlg4SnNJWWhHUXdHbzdQ?=
 =?big5?B?bFh1QUNvajVxRUthR1pTS3YrUlZQd29vTHFnUE1OUGtMbGczMWJuNk5GRDdUUDNU?=
 =?big5?B?M1lSK2pNcXRxaCszcnVDaVprQmVxbmkvR1JuZXpzSXl6S3BmNzZaaWp3V05UdDN2?=
 =?big5?B?NzJMYVVSRWJLZ3A0aDgxUnZhd2h4WTR5MVFkSlkxS0hnUS9oR2REQkRFWE1tbU1S?=
 =?big5?B?WlJRWnc5NTBpTFhPdlp5clFLV0tqOU9SdmFoV1dNNkRjeHpMaVdtMjVNY3lJVE5j?=
 =?big5?B?dHpXK3FkTlA3WHdGdDBBWXUrVHo5cmM3dTFLcEhyZWdEZ1hUcjU0eVlHblQyRXNJ?=
 =?big5?B?MUtmYm1MU0ZjSHZKQzlsRkFxRVpTY0RYWFduNjBYeFl4cG5yanBnMUNFVnNIdXQy?=
 =?big5?B?Q0RLd3FCZzJENlN2WkwzbTZVSWovM3NyTkxaaTNnSWwyL0hwKzhSMjVVN2hmOU8v?=
 =?big5?B?UFFTNllRNnU1S0NVRHc0WEJoVnVOcGFudDhLUm1VY3hEUFRDS2l3UHJwampHaFFV?=
 =?big5?Q?Oblz3dTNDI0bi1L59FdSrqoN?=
x-ms-exchange-antispam-messagedata-1: 3aivMyfZyDv0AA==
Content-Type: multipart/mixed;
 boundary="_004_LNXP123MB2075EFBF7A95E39FFD159BD6B95E2LNXP123MB2075GBRP_"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: Adalogics.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LNXP123MB2075.GBRP123.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: a59855b6-0d74-481f-2d9d-08df5b5507df
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 09:14:47.1950 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 4a262c48-49eb-487e-893b-c5902e6682ae
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: KKDAdr12KRRgnDrWHB2m7QVhoSd5LExiRDzxbyV/eIzMsZEciyv1e6XQDEB/H1NFaXBufps1ZHgllVoIQbxihQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CW1P123MB7904
X-Mailman-Approved-At: Wed, 16 Dec 2026 11:31:20 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-4.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,ZIPFILE
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--_004_LNXP123MB2075EFBF7A95E39FFD159BD6B95E2LNXP123MB2075GBRP_
Content-Type: multipart/alternative;
	boundary="_000_LNXP123MB2075EFBF7A95E39FFD159BD6B95E2LNXP123MB2075GBRP_"

--_000_LNXP123MB2075EFBF7A95E39FFD159BD6B95E2LNXP123MB2075GBRP_
Content-Type: text/plain; charset="big5"
Content-Transfer-Encoding: base64

SGVsbG8sDQoNCkkgd2FudCB0byByZXBvcnQgYSBjb21tYW5kLWluamVjdGlvbiBidWcgaW4gYGRy
aXZlcnMvZmFzdGJvb3QvZmJfY29tbWFuZC5jYDogdGhlIGZhc3Rib290IGNsaWVudCdzIHJhdyBg
b2VtIHBhcnRjb25mYC9gb2VtIGJvb3RidXNgIHBhcmFtZXRlciBpcyBpbnRlcnBvbGF0ZWQgaW50
byBhIGNvbnNvbGUgY29tbWFuZCBzdHJpbmcgYW5kIGV4ZWN1dGVkLCBzbyBhIGA7YCBpbiB0aGUg
cGFyYW1ldGVyIHJ1bnMgYSBzZWNvbmQsIGF0dGFja2VyLWNob3NlbiBVLUJvb3QgY29tbWFuZC4N
Cg0KQSBzZWxmLWNvbnRhaW5lZCByZXByb2R1Y2VyIGlzIGF0dGFjaGVkIChgQU5ULTIwMjYtQ0Iw
M1NZWEQtZTJlLnppcGApOyBpdCBidWlsZHMgVS1Cb290IGZyb20geW91ciByZXBvc2l0b3J5IChw
aW5uZWQgYXQgY29tbWl0IGA0OTZjYjY3NTk2Y2Y4M2EwYzc1YTljY2YxMzhjNmZiNDA2OWM3MzBm
YCwgY3VycmVudCBgbWFpbmApIGFuZCBkZW1vbnN0cmF0ZXMgdGhlIGlzc3VlIGluIG9uZSBjb21t
YW5kLg0KDQpUaGlzIGlzc3VlIHdhcyBmb3VuZCBieSBBbnRocm9waWMgdXNpbmcgQ2xhdWRlIHRv
IHN0dWR5IHRoZSBzZWN1cml0eSBvZiBvcGVuLXNvdXJjZSBzb2Z0d2FyZTsgSSBhbSBmcm9tIEFk
YSBMb2dpY3MgYW5kIGhhdmUgdmFsaWRhdGVkIGl0IG15c2VsZi4NCg0KIyMgU3VtbWFyeQ0KDQpg
b2VtX3BhcnRjb25mKClgIGFuZCBgb2VtX2Jvb3RidXMoKWAgYnVpbGQgYSBjb25zb2xlIGNvbW1h
bmQgd2l0aCBgc25wcmludGZgIGZyb20gdGhlIGZhc3Rib290IGNsaWVudCdzIHVuZXNjYXBlZCBz
dHJpbmcgYW5kIHBhc3MgaXQgc3RyYWlnaHQgdG8gYHJ1bl9jb21tYW5kKClgLCB3aGljaCBzcGxp
dHMgb24gYDtgLiBBIGNsaWVudC1zdXBwbGllZCBgOzxjb21tYW5kPmAgdGhlcmVmb3JlIGV4ZWN1
dGVzIGFueSBVLUJvb3QgY29uc29sZSBjb21tYW5kLCBpbmRlcGVuZGVudCBvZiBgQ09ORklHX0ZB
U1RCT09UX09FTV9SVU5gL2BDT05GSUdfRkFTVEJPT1RfVVVVX1NVUFBPUlRgLCB0aGUgb25seSBv
cHRpb25zIHRoZSBLY29uZmlnIGhlbHAgdGV4dCB3YXJucyBhYm91dC4NCg0KRml2ZSBpbi10cmVl
IGRlZmNvbmZpZ3MgZW5hYmxlIGBGQVNUQk9PVF9DTURfT0VNX1BBUlRDT05GYC9gX0JPT1RCVVNg
IHdoaWxlIGxlYXZpbmcgYE9FTV9SVU5gL2BVVVVfU1VQUE9SVGAgb2ZmOiBgc3RtMzJtcDE1X2Rl
ZmNvbmZpZ2AsIGBzdG0zMm1wMTVfdHJ1c3RlZF9kZWZjb25maWdgLCBgc3RtMzJtcDE1X2Jhc2lj
X2RlZmNvbmZpZ2AsIGBzdG0zMm1wMTUtb2R5c3NleV9kZWZjb25maWdgLCBgc3RtMzJtcDEzX2Rl
ZmNvbmZpZ2AuIEFuIGludGVncmF0b3IgZW5hYmxpbmcgb25seSB0aGUgIm1tYyBib290LXBhcnRp
dGlvbiIvIm1tYyBib290IGNvbmZpZ3VyYXRpb24iIG9wdGlvbnMgcmVhc29uYWJseSBleHBlY3Rz
IHRoZSBjb25zb2xlIHRvIHN0YXkgc2VhbGVkLg0KDQojIyBMb2NhdGlvbg0KDQotIGBvZW1fcGFy
dGNvbmYoKWAgoVggYnVpbGRzIGFuZCBydW5zIGBtbWMgcGFydGNvbmYgJXggJXMgMGAgd2l0aCB0
aGUgcmF3IGNsaWVudCBwYXJhbWV0ZXI6IFtgZHJpdmVycy9mYXN0Ym9vdC9mYl9jb21tYW5kLmNg
IEw2NDMtTDY2OF0oaHR0cHM6Ly9naXRodWIuY29tL3UtYm9vdC91LWJvb3QvYmxvYi80OTZjYjY3
NTk2Y2Y4M2EwYzc1YTljY2YxMzhjNmZiNDA2OWM3MzBmL2RyaXZlcnMvZmFzdGJvb3QvZmJfY29t
bWFuZC5jI0w2NDMtTDY2OCkuDQotIGBvZW1fYm9vdGJ1cygpYCChWCBpZGVudGljYWwgcGF0dGVy
biBmb3IgYG1tYyBib290YnVzICV4ICVzYDogW2Bkcml2ZXJzL2Zhc3Rib290L2ZiX2NvbW1hbmQu
Y2AgTDY3MC1MNjk1XShodHRwczovL2dpdGh1Yi5jb20vdS1ib290L3UtYm9vdC9ibG9iLzQ5NmNi
Njc1OTZjZjgzYTBjNzVhOWNjZjEzOGM2ZmI0MDY5YzczMGYvZHJpdmVycy9mYXN0Ym9vdC9mYl9j
b21tYW5kLmMjTDY3MC1MNjk1KS4NCi0gYEZBU1RCT09UX0NNRF9PRU1fUEFSVENPTkZgL2BfQk9P
VEJVU2AgS2NvbmZpZyBoZWxwLCB3aGljaCBwcm9taXNlcyBvbmx5IHRoZSBtbWMgc2lkZS1lZmZl
Y3QsIHVubGlrZSBgRkFTVEJPT1RfT0VNX1JVTmAncyBleHBsaWNpdCBhcmJpdHJhcnktZXhlY3V0
aW9uIHdhcm5pbmc6IFtgZHJpdmVycy9mYXN0Ym9vdC9LY29uZmlnYCBMMzEyLUwzMjVdKGh0dHBz
Oi8vZ2l0aHViLmNvbS91LWJvb3QvdS1ib290L2Jsb2IvNDk2Y2I2NzU5NmNmODNhMGM3NWE5Y2Nm
MTM4YzZmYjQwNjljNzMwZi9kcml2ZXJzL2Zhc3Rib290L0tjb25maWcjTDMxMi1MMzI1KS4NCg0K
IyMgUm9vdCBDYXVzZQ0KDQpgYGBjDQovKiBkcml2ZXJzL2Zhc3Rib290L2ZiX2NvbW1hbmQuYywg
Ym90aCBvZW1fcGFydGNvbmYoKS9vZW1fYm9vdGJ1cygpICovDQpjaGFyIGNtZGJ1ZlszMl07IC8q
IDMyIGJ5dGVzOiB0cnVuY2F0ZXMgYW55IGNvbW1hbmQgb3ZlciAzMSBjaGFycyAqLw0Kc25wcmlu
dGYoY21kYnVmLCBzaXplb2YoY21kYnVmKSwgIm1tYyBwYXJ0Y29uZiAleCAlcyAwIiwgbW1jX2Rl
diwgY21kX3BhcmFtZXRlcik7DQpydW5fY29tbWFuZChjbWRidWYsIDApOyAvKiBydW5fY29tbWFu
ZCgpIHNwbGl0cyBvbiAnOycgaW4gYm90aCB0aGUgaHVzaCBhbmQgc2ltcGxlIHBhcnNlcnMgKi8N
CmBgYA0KDQpgY21kX3BhcmFtZXRlcmAgaXMgdGhlIHVuZmlsdGVyZWQgdGV4dCBhZnRlciBgOmAg
aW4gdGhlIGZhc3Rib290IHBhY2tldC4gTm90aGluZyB3aGl0ZWxpc3RzLCBlc2NhcGVzLCBvciBs
b2NrLXN0YXRlLWdhdGVzIGl0IGJlZm9yZSBgcnVuX2NvbW1hbmQoKWA7IGBmbGFzaGluZ19yZWZ1
c2VfaWZfbG9ja2VkKClgIGlzIGEgc3R1YiB1bmxlc3MgYEZBU1RCT09UX0NNRF9GTEFTSElOR2Ag
aXMgYWxzbyBlbmFibGVkLCB3aGljaCB0aGUgYWZmZWN0ZWQgZGVmY29uZmlncyBkbyBub3Qgc2V0
Lg0KDQojIyBJbXBhY3QNCg0KQSBmYXN0Ym9vdCBjbGllbnQgdGhhdCByZWFjaGVzIGBvZW0gcGFy
dGNvbmZgL2BvZW0gYm9vdGJ1c2AgZXhlY3V0ZXMgYW4gYXJiaXRyYXJ5IHNlY29uZCBVLUJvb3Qg
Y29uc29sZSBjb21tYW5kLiBDaGFpbmVkIHdpdGggYSBwcmlvciBmYXN0Ym9vdCBgZG93bmxvYWRg
IG9mIHNoZWxsY29kZSB0byBgQ09ORklHX0ZBU1RCT09UX0JVRl9BRERSYCBhbmQgYGdvIDxhZGRy
PmAgKGRlZmF1bHQtZW5hYmxlZCBgQ01EX0dPYCksIHRoaXMgcmVhY2hlcyBmdWxsIGNvZGUgZXhl
Y3V0aW9uIGF0IGJvb3Rsb2FkZXIgcHJpdmlsZWdlOyBJIGRlbW9uc3RyYXRlZCB0aGUgaW5qZWN0
aW9uIHByaW1pdGl2ZSBpdHNlbGYgd2l0aCBhIGJlbmlnbiBgZWNob2AgcmF0aGVyIHRoYW4gYW4g
YWN0dWFsIGBnb2AganVtcCwgc28gSSBoYXZlIG5vdCByZS10ZXN0ZWQgdGhhdCBmaW5hbCBzdGVw
LiBUaGUgYXR0YWNrZXIgbXVzdCBhbHJlYWR5IGhhdmUgVVNCIG9yIGZhc3Rib290LVRDUC9VRFAg
YWNjZXNzIHRvIGEgZGV2aWNlIGluIGZhc3Rib290IG1vZGUuIEkgbGVhdmUgdGhlIGZpbmFsIHNl
dmVyaXR5IHRvIHlvdS4NCg0KIyMgUmVhY2hhYmlsaXR5IC8gU2NvcGUNCg0KQWxsIHRocmVlIGZh
c3Rib290IHRyYW5zcG9ydHMgKFVTQiBnYWRnZXQsIFRDUCwgVURQKSBmdW5uZWwgdGhlIHJhdyBj
bGllbnQgc3RyaW5nIGludG8gdGhlIHNhbWUgYGZhc3Rib290X2hhbmRsZV9jb21tYW5kKClgIKH3
IGBvZW1fcGFydGNvbmZgL2BvZW1fYm9vdGJ1c2AsIHdpdGggbm8gcGVyLXRyYW5zcG9ydCBzYW5p
dGl6YXRpb24uIGBjbWRidWZgIGlzIDMyIGJ5dGVzLCBzbyB0aGUgY29tcG9zZWQgY29tbWFuZCB0
cnVuY2F0ZXMgYXQgMzEgY2hhcmFjdGVycyChWCB2aXNpYmxlIGJlbG93IKFYIGJ1dCBzaG9ydCBj
b21tYW5kcyBsaWtlIGBnbyA8YWRkcj5gIG9yIGBlY2hvYCBmaXQgZWFzaWx5Lg0KDQojIyBWYWxp
ZGF0ZWQgRXZpZGVuY2UNCg0KU2FuZGJveCBVLUJvb3QgYnVpbGQgYXQgdGhlIHBpbm5lZCBjb21t
aXQsIHdpdGggYEZBU1RCT09UX0NNRF9PRU1fUEFSVENPTkZgL2BfQk9PVEJVU2Agb24gYW5kIGBG
QVNUQk9PVF9PRU1fUlVOYC9gVVVVX1NVUFBPUlRgIG9mZiwgZHJpdmVuIG92ZXIgZmFzdGJvb3Qt
VURQOg0KDQpgYGBjb25zb2xlDQpFeGVjdXRlOiBtbWMgcGFydGNvbmYgMCAwIDAgICAgICAgICAg
ICA8LSBiZW5pZ24gY29udHJvbDogbm8gbWFya2VyDQpFeGVjdXRlOiBtbWMgcGFydGNvbmYgMCAw
O2VjaG8gSU5KcHduUDQyDQpJTkpwd25QNDIgICAgICAgICAgICAgICAgICAgICAgICAgICAgICA8
LSBpbmplY3RlZCBjb21tYW5kIGV4ZWN1dGVkDQpFeGVjdXRlOiBtbWMgYm9vdGJ1cyAwIDA7ZWNo
byBJTkpwd25CNDINCklOSnB3bkI0Mg0KYGBgDQoNCkVhY2ggbWFya2VyIGFwcGVhcnMgZXhhY3Rs
eSBvbmNlLCBvbmx5IGluIHRoZSBpbmplY3RlZCBydW5zOyB0aGUgYmVuaWduIGNvbnRyb2wgcnVs
ZXMgb3V0IGFueSBvdGhlciBzb3VyY2Ugb2YgdGhlIG91dHB1dC4NCg0KIyMgUmVwcm9kdWNlciAo
YXR0YWNoZWQ6IGBBTlQtMjAyNi1DQjAzU1lYRC1lMmUuemlwYCkNCg0KYGBgY29uc29sZQ0KdW56
aXAgQU5ULTIwMjYtQ0IwM1NZWEQtZTJlLnppcCAmJiBjZCBBTlQtMjAyNi1DQjAzU1lYRA0KZG9j
a2VyIGJ1aWxkIC10IGFudC0yMDI2LWNiMDNzeXhkIHJlcHJvZHVjZXIvDQpkb2NrZXIgcnVuIC0t
cm0gYW50LTIwMjYtY2IwM3N5eGQNCmBgYA0KDQpUaGUgY29udGFpbmVyIGJ1aWxkcyB0aGUgVS1C
b290IGBzYW5kYm94YCB0YXJnZXQgYXQgdGhlIHBpbm5lZCBjb21taXQgd2l0aCBzdG9jayBgZ2Nj
YCAodGhpcyBpcyBhIGxvZ2ljIGJ1Zywgbm90IGEgbWVtb3J5LXNhZmV0eSBvbmUsIHNvIG5vIHNh
bml0aXplciBpcyBuZWVkZWQpLCBicmluZ3MgaXQgdXAgYXMgYSBmYXN0Ym9vdC1vdmVyLVVEUCB0
YXJnZXQgb24gbG9vcGJhY2ssIGFuZCBzZW5kcyBvbmUgYmVuaWduIGNvbnRyb2wgcGx1cyB0d28g
aW5qZWN0ZWQgcGFyYW1ldGVycy4gYHRyaWdnZXIucHlgIHNwZWFrcyB0aGUgcmVhbCBmYXN0Ym9v
dC1VRFAgd2lyZSBwcm90b2NvbCB1c2VkIGJ5IGBuZXQvZmFzdGJvb3RfdWRwLmNgLCBzbyB0aGUg
Y2xpZW50IHN0cmluZyByZWFjaGVzIGBmYXN0Ym9vdF9oYW5kbGVfY29tbWFuZCgpYCBleGFjdGx5
IGFzIGEgVVNCLSBvciBUQ1AtYXR0YWNoZWQgY2xpZW50J3Mgd291bGQ7IG9ubHkgdGhlIHRyYW5z
cG9ydCBkaWZmZXJzLCBzaW5jZSB0aGUgc2FuZGJveCB0YXJnZXQgaGFzIG5vIFVTQiBkZXZpY2Ug
Y29udHJvbGxlci4gRXZlcnl0aGluZyBydW5zIGluc2lkZSB0aGUgY29udGFpbmVyLg0KDQojIyBE
aXNjbG9zdXJlLCBDcmVkaXQgYW5kIE9TUyBTY2FubmVyDQoNCkZvdW5kIGJ5IEFudGhyb3BpYyB1
c2luZyBDbGF1ZGUgdG8gc3R1ZHkgdGhlIHNlY3VyaXR5IG9mIG9wZW4tc291cmNlIHNvZnR3YXJl
LCB2YWxpZGF0ZWQgbWFudWFsbHkgYnkgQWRhIExvZ2ljcy4gUGxlYXNlIGNyZWRpdCBDbGF1ZGUg
YW5kIEFkYSBMb2dpY3MuDQoNClRoaXMgZGlzY2xvc3VyZSBmb2xsb3dzIEFudGhyb3BpYydzIGNv
b3JkaW5hdGVkIHZ1bG5lcmFiaWxpdHkgZGlzY2xvc3VyZSBwb2xpY3kgKGh0dHBzOi8vd3d3LmFu
dGhyb3BpYy5jb20vY29vcmRpbmF0ZWQtdnVsbmVyYWJpbGl0eS1kaXNjbG9zdXJlLCA5MC1kYXkp
Lg0KDQpPU1MgU2Nhbm5lciBpcyBhIHNlcnZpY2UgYnkgQW50aHJvcGljIHRvIHNjYW4gb3Blbi1z
b3VyY2UgcmVwb3NpdG9yaWVzIGZvciBzZWN1cml0eSB2dWxuZXJhYmlsaXRpZXMuIFByb2plY3Rz
IHRoYXQgam9pbiB3aWxsIHJlY2VpdmUgdGhvcm91Z2gsIHBlcmlvZGljIHNlY3VyaXR5IHNjYW5z
IGJ5IG91ciBzdHJvbmdlc3QgbW9kZWxzIGF0IG5vIGNvc3QuIE1haW50YWluZXJzIHJlY2VpdmUg
YnVnIHJlcG9ydHMgaW5jbHVkaW5nIHJlcHJvZHVjZXJzIGFuZCBwcm9wb3NlZCBwYXRjaGVzLCB0
cmlhZ2VkIGFjY29yZGluZyB0byBhIHRocmVhdCBtb2RlbCB0aGV5IHNwZWNpZnkuDQoNCkVucm9s
bGluZyBpcyBzZWxmLXNlcnZlLCBhbGwgYSBtYWludGFpbmVyIG5lZWRzIHRvIGRvIGlzIG9wZW4g
YSBQUiBhdCBnaXRodWIuY29tL2FudGhyb3BpY3Mvb3NzLXNjYW5uZXIuDQoNCnJlZC5hbnRocm9w
aWMuY29tL29zcy1zY2FubmVyDQoNCktpbmQgcmVnYXJkcywNClN0ZXBoYW4NCkFEQSBMb2dpY3Mg
THRkIGlzIHJlZ2lzdGVyZWQgaW4gRW5nbGFuZC4gTm86IDExNjI0MDc0Lg0KUmVnaXN0ZXJlZCBv
ZmZpY2U6IDI2NiBCYW5idXJ5IFJvYWQsIFBvc3QgQm94IDI5MiwNCk9YMiA3REwsIE94Zm9yZCwg
T3hmb3Jkc2hpcmUgLCBVbml0ZWQgS2luZ2RvbQ0K

--_000_LNXP123MB2075EFBF7A95E39FFD159BD6B95E2LNXP123MB2075GBRP_
Content-Type: text/html; charset="big5"
Content-Transfer-Encoding: quoted-printable

<html>
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Dbig5">
<style type=3D"text/css" style=3D"display:none;"> P {margin-top:0;margin-bo=
ttom:0;} </style>
</head>
<body dir=3D"ltr">
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
Hello,</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
I want to report a command-injection bug in `drivers/fastboot/fb_command.c`=
: the fastboot client's raw `oem partconf`/`oem bootbus` parameter is inter=
polated into a console command string and executed, so a `;` in the paramet=
er runs a second, attacker-chosen
 U-Boot command.</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
A self-contained reproducer is attached (`ANT-2026-CB03SYXD-e2e.zip`); it b=
uilds U-Boot from your repository (pinned at commit `496cb67596cf83a0c75a9c=
cf138c6fb4069c730f`, current `main`) and demonstrates the issue in one comm=
and.</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
This issue was found by Anthropic using Claude to study the security of ope=
n-source software; I am from Ada Logics and have validated it myself.</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
## Summary</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
`oem_partconf()` and `oem_bootbus()` build a console command with `snprintf=
` from the fastboot client's unescaped string and pass it straight to `run_=
command()`, which splits on `;`. A client-supplied `;&lt;command&gt;` there=
fore executes any U-Boot console command,
 independent of `CONFIG_FASTBOOT_OEM_RUN`/`CONFIG_FASTBOOT_UUU_SUPPORT`, th=
e only options the Kconfig help text warns about.</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
Five in-tree defconfigs enable `FASTBOOT_CMD_OEM_PARTCONF`/`_BOOTBUS` while=
 leaving `OEM_RUN`/`UUU_SUPPORT` off: `stm32mp15_defconfig`, `stm32mp15_tru=
sted_defconfig`, `stm32mp15_basic_defconfig`, `stm32mp15-odyssey_defconfig`=
, `stm32mp13_defconfig`. An integrator
 enabling only the &quot;mmc boot-partition&quot;/&quot;mmc boot configurat=
ion&quot; options reasonably expects the console to stay sealed.</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
## Location</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
- `oem_partconf()` =A1X builds and runs `mmc partconf %x %s 0` with the raw=
 client parameter: [`drivers/fastboot/fb_command.c` L643-L668](https://gith=
ub.com/u-boot/u-boot/blob/496cb67596cf83a0c75a9ccf138c6fb4069c730f/drivers/=
fastboot/fb_command.c#L643-L668).</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
- `oem_bootbus()` =A1X identical pattern for `mmc bootbus %x %s`: [`drivers=
/fastboot/fb_command.c` L670-L695](https://github.com/u-boot/u-boot/blob/49=
6cb67596cf83a0c75a9ccf138c6fb4069c730f/drivers/fastboot/fb_command.c#L670-L=
695).</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
- `FASTBOOT_CMD_OEM_PARTCONF`/`_BOOTBUS` Kconfig help, which promises only =
the mmc side-effect, unlike `FASTBOOT_OEM_RUN`'s explicit arbitrary-executi=
on warning: [`drivers/fastboot/Kconfig` L312-L325](https://github.com/u-boo=
t/u-boot/blob/496cb67596cf83a0c75a9ccf138c6fb4069c730f/drivers/fastboot/Kco=
nfig#L312-L325).</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
## Root Cause</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
```c</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
/* drivers/fastboot/fb_command.c, both oem_partconf()/oem_bootbus() */</div=
>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
char cmdbuf[32]; /* 32 bytes: truncates any command over 31 chars */</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
snprintf(cmdbuf, sizeof(cmdbuf), &quot;mmc partconf %x %s 0&quot;, mmc_dev,=
 cmd_parameter);</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
run_command(cmdbuf, 0); /* run_command() splits on ';' in both the hush and=
 simple parsers */</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
```</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
`cmd_parameter` is the unfiltered text after `:` in the fastboot packet. No=
thing whitelists, escapes, or lock-state-gates it before `run_command()`; `=
flashing_refuse_if_locked()` is a stub unless `FASTBOOT_CMD_FLASHING` is al=
so enabled, which the affected defconfigs
 do not set.</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
## Impact</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
A fastboot client that reaches `oem partconf`/`oem bootbus` executes an arb=
itrary second U-Boot console command. Chained with a prior fastboot `downlo=
ad` of shellcode to `CONFIG_FASTBOOT_BUF_ADDR` and `go &lt;addr&gt;` (defau=
lt-enabled `CMD_GO`), this reaches full
 code execution at bootloader privilege; I demonstrated the injection primi=
tive itself with a benign `echo` rather than an actual `go` jump, so I have=
 not re-tested that final step. The attacker must already have USB or fastb=
oot-TCP/UDP access to a device in
 fastboot mode. I leave the final severity to you.</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
## Reachability / Scope</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
All three fastboot transports (USB gadget, TCP, UDP) funnel the raw client =
string into the same `fastboot_handle_command()` =A1=F7 `oem_partconf`/`oem=
_bootbus`, with no per-transport sanitization. `cmdbuf` is 32 bytes, so the=
 composed command truncates at 31 characters
 =A1X visible below =A1X but short commands like `go &lt;addr&gt;` or `echo=
` fit easily.</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
## Validated Evidence</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
Sandbox U-Boot build at the pinned commit, with `FASTBOOT_CMD_OEM_PARTCONF`=
/`_BOOTBUS` on and `FASTBOOT_OEM_RUN`/`UUU_SUPPORT` off, driven over fastbo=
ot-UDP:</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
```console</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
Execute: mmc partconf 0 0 0 &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&lt;- =
benign control: no marker</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
Execute: mmc partconf 0 0;echo INJpwnP42</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
INJpwnP42 &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &n=
bsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&lt;- injected command executed</div=
>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
Execute: mmc bootbus 0 0;echo INJpwnB42</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
INJpwnB42</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
```</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
Each marker appears exactly once, only in the injected runs; the benign con=
trol rules out any other source of the output.</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
## Reproducer (attached: `ANT-2026-CB03SYXD-e2e.zip`)</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
```console</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
unzip ANT-2026-CB03SYXD-e2e.zip &amp;&amp; cd ANT-2026-CB03SYXD</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
docker build -t ant-2026-cb03syxd reproducer/</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
docker run --rm ant-2026-cb03syxd</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
```</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
The container builds the U-Boot `sandbox` target at the pinned commit with =
stock `gcc` (this is a logic bug, not a memory-safety one, so no sanitizer =
is needed), brings it up as a fastboot-over-UDP target on loopback, and sen=
ds one benign control plus two injected
 parameters. `trigger.py` speaks the real fastboot-UDP wire protocol used b=
y `net/fastboot_udp.c`, so the client string reaches `fastboot_handle_comma=
nd()` exactly as a USB- or TCP-attached client's would; only the transport =
differs, since the sandbox target
 has no USB device controller. Everything runs inside the container.</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
## Disclosure, Credit and OSS Scanner</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
Found by Anthropic using Claude to study the security of open-source softwa=
re, validated manually by Ada Logics. Please credit Claude and Ada Logics.<=
/div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
This disclosure follows Anthropic's coordinated vulnerability disclosure po=
licy (https://www.anthropic.com/coordinated-vulnerability-disclosure, 90-da=
y).</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
OSS Scanner is a service by Anthropic to scan open-source repositories for =
security vulnerabilities. Projects that join will receive thorough, periodi=
c security scans by our strongest models at no cost. Maintainers receive bu=
g reports including reproducers
 and proposed patches, triaged according to a threat model they specify.</d=
iv>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
Enrolling is self-serve, all a maintainer needs to do is open a PR at githu=
b.com/anthropics/oss-scanner.</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
red.anthropic.com/oss-scanner</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
Kind regards,</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
Stephan</div>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN"><span style=
=3D"FONT-SIZE: 10pt; FONT-FAMILY: Arial; WIDTH: 483px; PADDING-BOTTOM: 20px=
; PADDING-TOP: 20px; font-size: 10px; color: gray" valign=3D"top" colspan=
=3D"2">ADA Logics Ltd is registered in England.
 No: 11624074.<br>
Registered office: 266 Banbury Road, Post Box 292, <br>
OX2 7DL, Oxford, Oxfordshire , United Kingdom</span>
</body>
</html>

--_000_LNXP123MB2075EFBF7A95E39FFD159BD6B95E2LNXP123MB2075GBRP_--

--_004_LNXP123MB2075EFBF7A95E39FFD159BD6B95E2LNXP123MB2075GBRP_
Content-Type: application/x-zip-compressed; name="ANT-2026-CB03SYXD-e2e.zip"
Content-Description: ANT-2026-CB03SYXD-e2e.zip
Content-Disposition: attachment; filename="ANT-2026-CB03SYXD-e2e.zip";
	size=7541; creation-date="Wed, 16 Dec 2026 09:14:33 GMT";
	modification-date="Wed, 16 Dec 2026 09:14:46 GMT"
Content-Transfer-Encoding: base64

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
64PHrrXXn0SkWA0XNlyqVczBG46AhKGgUlKpudUV3lMq2Lg1Y7h/rkV8PvNQfD58oMTt9t0L2w19
N7LdS/LMiqY7JniqFVtbW45rWS5idxy303G73Zoxmc9ncxd1WFKxy9sixP1owlHWBV3rWzMiLEa9
b2hUgyiKKDLGNP5HB47+L4rJWg6cpgumfV4zRlxQpGhjrkK6YwGVZ9B3IAtiohmdFU+VoGjmcyLC
M8hSpq9ovAq25CnmJAS8JvARpme8wGA6q0LfOSQmIjEfEOIDUxvIMQcaNUX/J7ART4KK2ZOgWEJ5
prAy0+EUr02w9hn3vJEOWDM+4Tbac1JJUSR4gnr+sKGCtlqt2jtsYPaxUsQ9N9Dk0CakUG/vb7R2
pRL1/MqIeJaGNeM21XA0E0bimjHLlHtYnu1YWHQyFkqIE2+Om2xK8xhUbaxDW53ppV0s9Zs8IMeQ
uPhF5y2v5ZTDjsQsrHbhHmmrtj8tUuej7NU9Xcwlk4qmefdw8UJYcJYAW58u/Nq47yMNMoXFx+nm
IH9YHvwidjwA3qjMI9lh6xE/p3/K60g2vxGiYvMsWqFbx8Gu3xEstxl896dUqz8m8/HtaFGo0Wjm
edirevtJPvDsp465Nxm3jAUOS8/HgJf3J86UYRbgMUk5Sob4QsVVPmSVc4Lx1mWli/WGlAckk7iD
yNJVUd5GExTHyS7PaL6fTLL1WktGXXtjWAkEGxc3DQuBNsrWyKdEuWXoeTxb5WOnT3VX4ezYMszc
NmAShQEHyBTVsXGoo9zwB5lvHmVxDEES+ll0VWQBBocU6DeAl0ITdzYN59L9Zjd27NPvX/QdCmp1
1XXf3WSdvltZaZ5liYMNDb64JY0AD6KCMMsHRc1VPfCvzLAkEo8aTteaGnyFBo0Sd3N/k1C8n+yD
xbW2KOA1oWox+et2MbCM/wFQSwECFAMUAAAACAAAACEAp0nyTQIFAABYCQAAJwAAAAAAAAAAAAAA
pAEAAAAAQU5ULTIwMjYtQ0IwM1NZWEQvcmVwcm9kdWNlci9Eb2NrZXJmaWxlUEsBAhQDFAAAAAgA
AAAhAKukOOnXAQAA0QMAADQAAAAAAAAAAAAAAKQBRwUAAEFOVC0yMDI2LUNCMDNTWVhEL3JlcHJv
ZHVjZXIvZmFzdGJvb3Rfc2FuZGJveC5jb25maWdQSwECFAMUAAAACAAAACEA5fVV21AFAABSCwAA
IwAAAAAAAAAAAAAA7QFwBwAAQU5ULTIwMjYtQ0IwM1NZWEQvcmVwcm9kdWNlci9ydW4uc2hQSwEC
FAMUAAAACAAAACEApOK2PnkIAAC/EgAAJwAAAAAAAAAAAAAApAEBDQAAQU5ULTIwMjYtQ0IwM1NZ
WEQvcmVwcm9kdWNlci90cmlnZ2VyLnB5UEsBAhQDFAAAAAgAAAAhAFejWKWpBQAASw0AACcAAAAA
AAAAAAAAAKQBvxUAAEFOVC0yMDI2LUNCMDNTWVhEL3JlcHJvZHVjZXJfb3V0cHV0LnR4dFBLBQYA
AAAABQAFALIBAACtGwAAAAA=

--_004_LNXP123MB2075EFBF7A95E39FFD159BD6B95E2LNXP123MB2075GBRP_--
