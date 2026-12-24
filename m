Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 247E3606A32A
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 15:02:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=OM6c1owC;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=infineon.com header.i=@infineon.com header.a=rsa-sha256 header.s=IFXMAIL header.b=E1d2jvG6;
	dkim=pass (1024-bit key) header.d=infineon.onmicrosoft.com header.i=@infineon.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-infineon-onmicrosoft-com header.b=j+ICS1bd
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 00A5140C00;
	Thu, 24 Dec 2026 15:02:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IdY8-6EHSSnV; Thu, 24 Dec 2026 15:02:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 3C94140C24
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798124559;
	b=M8V5gX4E4x3KzJ3o/ZuZ2V8XgDCxHgE9j4ONEOZmZ4Svs3k6k8xwEhD9g+egAfejnHym
	 w6374PUCcReIWWnePWfgrzjsmnDCktbjQED/aC6CuX6GNyQi6P2VedgoTW3mMZwHaa8vB
	 jZ/8JOoNa4N5kYtZCCUsdpY5/rTWPAJ1AtlVOMXNyP6RMPyorhyWo4yTL+HYX+1eiMWjU
	 mq1O3FtFx2V1E+4M3dnh93Z6fjsUQC0LFegK8WlXimaXCXt/keG64afx0m+Vff+UZPPwz
	 9a0LLBAUOpkKAMc09G3sNSxaJ75ONUGsqaJsOXGV6QnWHyeTG4DpxHPY/rhtxgl/vAw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798124559;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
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
	bh=ImdzzhRZg6ZefXkz+EX6Amq+8zpexJSowZN8+lnNfho=;
	b=RaRjDEDAyNsEPdl90pJOc9K2yrs1WtAg2i8aacy8d4NTTNCI/5LFneVGVGalQ3JjF7Gh
	 62qbflNEAaSjPE3QMWlDoAGJPdErSjhlciel+poiWx1/TZcZ/ANfXf8fFJ4L9vMSzAScu
	 ERAubZjpys2QxGyAW2maxlNw9g6kBcNvERP8ElZHa84hvf52GghssqQQ9tsrL2FQCf5ac
	 V0mti7TvV4Wo35MYmHxtqOGwW0X+drzLx/Mquo9E3VSk2P7qv7mE6c4NwHg6mbYRzi8Lv
	 7KalulJvLQkwzd7pR7rIISNq8dI72nuCh563iR0b/Y4OjVwrbfT1xLRFd7dyaZ9wztw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798124559;
	bh=ImdzzhRZg6ZefXkz+EX6Amq+8zpexJSowZN8+lnNfho=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=OM6c1owCGvUHd2KhgnmLUaIcZ4a/3e+cTftcp8wb/gN+RBOP9f9LnaMCpMYPWkDF+
	 vp02/3xUVvAocwZ8GznKtTAZlL4T0lA/SwBovtiUixceq4lc6xG5ZqTZF9oK4tHKjf
	 wf3VWe4SYz1wn/6UuCgw3R9jrHT3ugo3u+E5EoAPN2TO7IaXugUGaeoHaBvsN8O3M/
	 s8B/4hFpwP/PEvvGbphs/ulS5J38wmRouN4SuXhJ6CLDi5i0nD3oJWzUEccEqF4EH6
	 SWqvD2wZ6/AWAraXTuqP4YmgMAt99ibBRcrGIb3GnJRlR1PTGkUB49Z1ywMy6qR7yj
	 s/GM1/9TvZQQQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3C94140C24;
	Thu, 24 Dec 2026 15:02:39 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 33CD02F5
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 07:33:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 19561401F3
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 07:33:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AsHi-2lpLjCJ for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 07:33:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org D1F8B4008F
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=217.10.52.204
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=217.10.52.204;
 helo=smtp9.infineon.com; envelope-from=takahiro.kuwano@infineon.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=infineon.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key, unprotected) header.d=infineon.com
 header.i=@infineon.com header.a=rsa-sha256 header.s=IFXMAIL header.b=E1d2jvG6;
 dkim=pass (1024-bit key,
 unprotected) header.d=infineon.onmicrosoft.com
 header.i=@infineon.onmicrosoft.com header.a=rsa-sha256
 header.s=selector2-infineon-onmicrosoft-com header.b=j+ICS1bd
Received: from smtp9.infineon.com (smtp9.infineon.com [217.10.52.204])
 by smtp2.osuosl.org (Postfix) with ESMTPS id D1F8B4008F
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 07:33:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
 d=infineon.com; i=@infineon.com; q=dns/txt; s=IFXMAIL;
 t=1798097604; x=1829633604;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=FXKjQD9WMLC6uo2vtK4J/P0m8Ct9MbJYnZCuZZLEndI=;
 b=E1d2jvG6bNutKMbWo7BX7gAyb+tAvNR41hl6KQ/D4OgfFD44LWC8XCqU
 7qfDurUgOo/SzLpmuv6woYl4kwbZDluamAkcWcUftC6WgglH0En7efKij
 i6+MXVQV5hOdkoFBw32AkmnJsrItAL55GedTZfdBCILsVmxTIWQu/Uf2q I=;
X-CSE-ConnectionGUID: nwnuedhlSm+MwzmqReqNaQ==
X-CSE-MsgGUID: cHXJmECGTQOB1fd9tO3BFQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="123632377"
X-IronPort-AV: E=Sophos;i="6.29,124,1794870000"; d="scan'208";a="123632377"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO MUCSE805.infineon.com) ([172.23.29.31])
 by smtp9.infineon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 24 Dec 2026 08:29:21 +0100
Received: from MUCSE825.infineon.com (172.23.29.18) by MUCSE805.infineon.com
 (172.23.29.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 24 Dec
 2026 08:29:20 +0100
Received: from MUCSE801.infineon.com (172.23.29.27) by MUCSE825.infineon.com
 (172.23.29.18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 24 Dec
 2026 08:29:20 +0100
Received: from DMUCS0011.ifxdmz.net (10.32.24.69) by MUCSE801.infineon.com
 (172.23.29.27) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58 via Frontend
 Transport; Thu, 24 Dec 2026 08:29:20 +0100
Received: from DB3PR08CU002.outbound.protection.outlook.com (40.93.64.81) by
 ifxsmtp-edge.infineon.com (10.32.8.117) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 24 Dec 2026 08:29:19 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=infineon.onmicrosoft.com; s=selector2-infineon-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ImdzzhRZg6ZefXkz+EX6Amq+8zpexJSowZN8+lnNfho=;
 b=j+ICS1bdClTwkf2pKKkuFI183kR1bd0XoWrfU8mkhyr0v5PW7Un4eTcYD9wWDbocXIiF0aiQ85fvulytz3sqA1gEt9yiF6/ny/Q2tdKoYSKIxk+7pPwSBvd/3XrvqP9QpiVraESJY63h4gyElc1hZ+kC/G08rkxzjB7TqJbbe5s=
Received: from MA9PR03MB672438.eurprd03.prod.outlook.com
 (2603:10a6:250:101::14) by AM9PR03MB6916.eurprd03.prod.outlook.com with HTTP
 via P2P; Thu, 24 Dec 2026 07:29:18 +0000
Received: from MA9PR03MB672438.eurprd03.prod.outlook.com
 ([fe80::bc79:b6b8:9e94:bb18]) by MA9PR03MB672438.eurprd03.prod.outlook.com
 ([fe80::bc79:b6b8:9e94:bb18%3]) with mapi id 15.21.0731.011; Thu, 24 Dec 2026
 07:29:18 +0000
From: <Takahiro.Kuwano@infineon.com>
To: <padmarao.begari@amd.com>, <u-boot@lists.u-boot-project.org>,
 <michal.simek@amd.com>
CC: <git@amd.com>, <venkatesh.abbarapu@amd.com>,
 <tejas.arvind.bhumkar@amd.com>, <vigneshr@ti.com>, <trini@konsulko.com>
Subject: RE: [PATCH v2 5/5] mtd: spi-nor: Disable chip erase for n25q512ax3
 flash
Thread-Topic: [PATCH v2 5/5] mtd: spi-nor: Disable chip erase for n25q512ax3
 flash
Thread-Index: AQHdiI3gzA5gOK+dCEKfzvbTwBXEO7dr370g
Date: Thu, 24 Dec 2026 07:29:18 +0000
Message-ID: <MA9PR03MB6724384710FCADFD8900044EE19326A@MA9PR03MB672438.eurprd03.prod.outlook.com>
References: <20261210100300.974419-1-padmarao.begari@amd.com>
 <20261210100300.974419-6-padmarao.begari@amd.com>
In-Reply-To: <20261210100300.974419-6-padmarao.begari@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=infineon.com;
x-ms-traffictypediagnostic: MA9PR03MB672438:EE_|AM9PR03MB6916:EE_
x-ms-publictraffictype: Email
client-request-id: 8ee9724b-10b3-4843-a595-5bca06ea6fe6
request-id: cba95a81-3287-433f-783c-08df618f9ed7
x-ms-office365-filtering-correlation-id: cba95a81-3287-433f-783c-08df618f9ed7
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|261223233116899003|23010399003|366016|376014|1800799024|4143699003|56012099006|11063799006|22082099003|18002099003|38070700021|261026121527099003|261021121427099003|261102123227099003|261021123027099003|261009223027099003|10067099003;
x-microsoft-antispam-message-info: wTR+bYunVXJ64U1e8rZMbnwCVPQ7L9j8Zwmr+fHlcG1cSLisRvT3G5VS4g9zJThjdq+GMtBfQY2An69A3ND7eiPG4rrdjhQ+zM1ZzR/glF97yj8Gn8MoXmNHLF1ZEDutvVBLHPm7D934AQA+kYbhlX8KYV2Q8mAWeAI5rnRhhQjOD3lbJtWp8A+Rm/ewccEk8Y0C7/V1CoG9jK/AXtm1/BiSLmLuZ9+A4exLy+ab5KZMY+r7FuZ8xoudlpvKJq2drgFN+80l/5XlD+QltGn5too2VJlKzvUFb3MIJNMPt1RvM8o+fj/sda6p+GWaBIFJxP4F0yx5w1yTrBsszpWXd+XxFv08Oh91yiN/CbL1PoTlqElmBIFRY07czNsEiwSHNlAuZwX+prhVGTrkPbbMqSjUAIAlGakJEReP1c9fQfZ+u3DEx0N2UR1UU52sKbPBzIgm8bneVxhLDupJje1nmdyeryjPBXbq35luD+lDH/zE42Azaq/6XwAeDAFtaCVdfAGQr614o/ywW6MtiHQmrJLDU8zKWp+nKplA2r2lByLpvoHxqB+SV75IrDC0iIKUESDYmKKoPldU9VlvtLl4uMmhvsawn7U8IZwVNj1pREQ3AJLKhsC1Ciarr5Sk1YzLPkQjWqN2xr0MWdja0L3aTl91K+vSyo+1743ew3hZ0cRPi82rfyuo3emefeVG90HwnaVkBKPJgBjmjPOGZImACcNidWfGUqcnGwWGh2lyeEo=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(23010399003)(366016)(376014)(1800799024)(4143699003)(56012099006)(11063799006)(22082099003)(18002099003)(38070700021)(261026121527099003)(261021121427099003)(261102123227099003)(261021123027099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?3GnVbNq7X1xeVWDy4uAcyWct07PK7CA11uq60S0Vgu+fx3XSWAkQ9CFIPGlg?=
 =?us-ascii?Q?PQX11Sl2y2Kr9mYoNFZ/WKemSKNVLPYlNCvGq+0vYwQUfjqFXAQx9PIvaLhT?=
 =?us-ascii?Q?Ojoa0qRHt5IQzr0qI27O+GOCumCm07+/Y2HpIuG0XWHRraMMywLLUsnrzsCL?=
 =?us-ascii?Q?/rqPW86sP4ye45ma56pQHiDU1LHor8YcKGCMV8nlyOa/jeySdtMb1YXPZdu4?=
 =?us-ascii?Q?8FlIY9sFBeAY3YTinOzG2v8lHoapyk6m6zrkkVyD7QoKuelMmvS/ZihIA5lR?=
 =?us-ascii?Q?8rBAwxP5fOXkM7kZwbPpV3QS/irvYmueOHcARZtKzFh5lMG7/35+odUqMNwh?=
 =?us-ascii?Q?9hcd9apFsGtm75eZKG3mwVzZcMiz7BUY37mLHdWbUg2GxZ9m3TftgjUzc6GT?=
 =?us-ascii?Q?DdsWFPTybVMYz2euibUiSD8eeBKjfOoWuUZz7I0t/Sl9YUEXR4eQ1U6lA0gK?=
 =?us-ascii?Q?NvA6POvybqzZQK9G5Mgh/wwD8LmWWs/l7WQ8OH7QiZqOcxrKbOBVcR6O7vzt?=
 =?us-ascii?Q?GMkkaSr7MSu02vSMEoKenFHVjgNZm+nuCgY+xgdyU0NzhXdnDKOAwOoczMAg?=
 =?us-ascii?Q?nqPnzeIDbDmCQQxm72J7sYSGGGY6lS+5dOtFe1dN0qBqUnWU+nQ8rbJvMvYe?=
 =?us-ascii?Q?uUvdshwlIFwST9bCYsVOMGxDiP7FMA4HnMq27ofCepOezvHnNla4Q3VawGih?=
 =?us-ascii?Q?CfovJxenDhSOtDIjrsJ30QUdOBc72Z/VncE+XWczMcH+bM7Ah9GIyImH6/ZR?=
 =?us-ascii?Q?uIj+jV25PBeVx8OCrBj8y0wPBe8Ef+NR/33Z13H3VnA8CUzLQeBjgMGUUVSe?=
 =?us-ascii?Q?H5gsVIGHDdG0YswizZ9m51Z2OWgBiuvxg7tjmvO0AOQwkTtfajoplKdqOm1y?=
 =?us-ascii?Q?OVYf6Rdvrdp+u4kkzN2KgXXdLw5eDIG95GzffuHnVy0ULZnkjMIyZVrGOGkB?=
 =?us-ascii?Q?EEWdiQeWfge95h/XTEeeSIisc8NPfuKwNuvpIEBcolTG1BvaX8sIsCz3rJP7?=
 =?us-ascii?Q?H3+Pa+0X76pWrQVtgGGzADzZqPlDez50ZcOdnLNpTJf82zveSZKUI5HRcN2H?=
 =?us-ascii?Q?iuoXb226xQaf2TWMNNpw3zTKxaZSlWnTFB+UQK74iVtgg2tROUs6W3fKsqYZ?=
 =?us-ascii?Q?KCSqKQ7QULaNTObOP9Cuet3lhoooEzJXJoF70QiEfW98zz+fNMjDYQbBWatB?=
 =?us-ascii?Q?HoSk8FmBL6nw7A4qCNfEnceSlipFJC4qMuFcGiIODcUjYG2/44b4UvkOhbhf?=
 =?us-ascii?Q?f5+cys5Rvorj6OCnydepjiB13IgfBthyURLo4+dWuwja8gBYpiYLhghQUjLD?=
 =?us-ascii?Q?H2aCAD+x+zpNL1meEmDiDfNi2fqQDZ1e2Gm955bHp5eAh0dH3e/iHQAO9dNY?=
 =?us-ascii?Q?RjDIcvev5+Z4Sr6f5xwPpeUB0yviYu4TnnLybm3rYjt4T6blAZDYhNWPYuTr?=
 =?us-ascii?Q?OfiSvfoARFJeqREzIoHbK/AzDuPGk8BclSZQbxQP5gXzyAq6EzLcIO5mGrmG?=
 =?us-ascii?Q?njFNkQfAKI+nnwXWI8CPSqadZnvw/YFyh1zWsU8OJiypi3ODCdsFtqaDrbHT?=
 =?us-ascii?Q?6VjoYOn40H3N149k6Q0rrxYpF2ImOrQZfJE2hB8ehpIsasliKsas/F1moqX1?=
 =?us-ascii?Q?M841/ABstVIXLKms+6umk7qzIfGzKJ7P8pbJHXmA5Ztmwsl4dwqWeMiQ12la?=
 =?us-ascii?Q?/PqLkcL+iyOL6+H/JxrAbf5PpmR0HhUfNHr8YD2nWVp+8IAOfVwbklsB2vzh?=
 =?us-ascii?Q?4lu0KbZqwKQjZTGD4DmH3z3rw8CHYpk=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: THIra5W6TdSt/56xCM0uGZ0D56qOaEbELE5QPhfhy1voDvcTnnMMym6l4v7qD+/9pQwyA8lJwxBLej9bJmBLzLl0Gj+cNE7qe9AvS0cZe4XXcC/rEXJZR3gNFsPamyJrmyot/qbmXA1WOi8sGDcIEsHLMquiY0/tZiI8R37sUY4LSnavEfYoJAMWsJtBTcq64dmpr3rpK3T6lTfF/ShirK82NDNX9aVVNDtfhXyuTbdMfIRve+tFdV3sfUC+Xg13J/862CSt48hhDLGBXLKrFdRssRcJrCkrc/uc2XWNoZF4AdlnjaVEJCgcnqxeWg9mz0/Fu6qfPeLKniq7ja+ung==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MA9PR03MB672438.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cba95a81-3287-433f-783c-08df618f9ed7
X-MS-Exchange-CrossTenant-originalarrivaltime: 24 Dec 2026 07:29:18.2132 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: eeb8d0e8-3544-41d3-aac6-934c309faf5a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: qqmvI6yrfsZNN/y7sLIj7FJSNa7PJUW66Hagmt8IuiSPnGRydcLK50IT9MpBfb7IAJ3cUM93wJAgGISK1ags67+AfydyXeGBeqlzG3Vya1A=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR03MB6916
X-OriginatorOrg: infineon.com
X-Mailman-Approved-At: Thu, 24 Dec 2026 15:02:11 +0000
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> From: Venkatesh Yadav Abbarapu <venkatesh.abbarapu@amd.com>
>=20
> Chip erase does not work on the n25q512ax3 flash, so set NO_CHIP_ERASE
> to use sector erase instead.
>=20
> Signed-off-by: Tejas Bhumkar <tejas.arvind.bhumkar@amd.com>
> Signed-off-by: Venkatesh Yadav Abbarapu <venkatesh.abbarapu@amd.com>
> Signed-off-by: Padmarao Begari <padmarao.begari@amd.com>
> ---
>  drivers/mtd/spi/micron-st.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/drivers/mtd/spi/micron-st.c b/drivers/mtd/spi/micron-st.c
> index 23ee48482ae..f2ca716c449 100644
> --- a/drivers/mtd/spi/micron-st.c
> +++ b/drivers/mtd/spi/micron-st.c
> @@ -27,7 +27,7 @@ static const struct flash_info micron_nor_parts[] =3D {
>                  USE_FSR) },
>         { INFO("n25q512a",    0x20bb20, 0, 64 * 1024, 1024, SECT_4K | USE=
_FSR | SPI_NOR_QUAD_READ) },
>         { INFO6("mt25ql512a",  0x20ba20, 0x104400, 64 * 1024, 1024, SECT_=
4K | USE_FSR | SPI_NOR_QUAD_READ |
> SPI_NOR_4B_OPCODES) },
> -       { INFO("n25q512ax3",  0x20ba20, 0, 64 * 1024, 1024, SECT_4K | USE=
_FSR | SPI_NOR_QUAD_READ) },
> +       { INFO("n25q512ax3",  0x20ba20, 0, 64 * 1024, 1024, SECT_4K | USE=
_FSR | SPI_NOR_QUAD_READ | NO_CHIP_ERASE) },
>         { INFO("n25q00",      0x20ba21, 0, 64 * 1024, 2048, SECT_4K | USE=
_FSR | SPI_NOR_QUAD_READ | NO_CHIP_ERASE) },
>         { INFO("n25q00a",     0x20bb21, 0, 64 * 1024, 2048, SECT_4K | USE=
_FSR | SPI_NOR_QUAD_READ | NO_CHIP_ERASE) },
>         { INFO("mt25ql01g",   0x21ba20, 0, 64 * 1024, 2048, SECT_4K | USE=
_FSR | SPI_NOR_QUAD_READ | NO_CHIP_ERASE) },
> --
> 2.34.1

Acked-by: Takahiro Kuwano <takahiro.kuwano@infineon.com>

