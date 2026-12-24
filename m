Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5618606A322
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 15:02:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=GMKPti2W;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=infineon.com header.i=@infineon.com header.a=rsa-sha256 header.s=IFXMAIL header.b=N3/K+jb+;
	dkim=pass (1024-bit key) header.d=infineon.onmicrosoft.com header.i=@infineon.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-infineon-onmicrosoft-com header.b=rnLIJ9lr
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8295060C2E;
	Thu, 24 Dec 2026 15:02:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id J9XY2YOZjD46; Thu, 24 Dec 2026 15:02:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 4983260C16
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798124556;
	b=ZACGwIzA+Nld7pmkoDskx3rrmAPw0RMCG4UIFigqvHlqT0N3y3O8AA6Ob6VIub7z/mmb
	 tpTxCeAPVzgLRmsdPWddmPv79V9WxyAOuLHivueNP9Xgqc8bhlklZr8nklNGetvWPRUM+
	 uM4aTjXjANqO/l2AJkvHiSWnNo0Ph4dflkZkwUZhmwMxyXcPmwBsBSzF3vbyMyPWnr3lA
	 3uELI/VEJEujnXnfptvHLBe4MhURGKyXpowHpeVAFV3R1xmDmJfFxz6dh3GPlonpxYfKu
	 2mPvr8b7X8fnOCbBRAeec7UU0ZROVUzDk/c6Qr0aZkxxmrUz8Kku0z/5H8WuDcdw1BQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798124556;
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
	bh=g3v3Ea4eSb0kp8SnGf/miLbdkg5wrCCUnD/QtIe2ttY=;
	b=NFWeqLqoqQ3yFzsFVYHqhMP2cNJRuVmaHaq7bj199qJLT/fL4xNhXOni7NVqbuaqxQI/
	 n10S+ibAQvdVIjxghZ3FZ+2VBPU0+qnMCX3WlH9SWJbAfl3axHU5SqdDZhPdMzT1xmh/U
	 1mhaRWfogHEyDZR5dG4kplooHsup7y8iYhBdvTtjq6VrTrd2GYr6I6be+lntXGXGj5wfb
	 1kC2JThK6tynXZb+jxqwMxAuKAZct4nwR42Yf8orkkdTeF939z6axczSBLATaMurVYMmU
	 pcyHV8pb1XnA16+LTuK3nmNxPjmy7lAedpaeL83jqjoOkOj3igy5Upnsjt4TVvj/1/Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798124556;
	bh=g3v3Ea4eSb0kp8SnGf/miLbdkg5wrCCUnD/QtIe2ttY=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=GMKPti2WOjt46Fg++s86W6Wi5Z/iD1NxcDIZ6Zcbvdv/CuYPMuCAqRWsxuwL6Z5fc
	 oavG7JDFWm7ODM9bA9+BDkcJttbN0MkQAuJWrju8vMeQn7WS0zFZE//bM6QHRGpVZv
	 f4PlBoZYzqyRBc+oD/M0BXuFtykiAHaalCEnlL+ap0GcHYrR6WpzgK/SpajLwEAWJ5
	 i1qPxmeb6yk5Qv1qfDb44wQXRu4xrs3ysPyjENIa6ZHK0cMG/rfzLO3zcGGfqlpYJe
	 2DKe+XR4VGne+raiWzxiXeDOdtrpmkCtEoRs+ex2zujgtZ5HrDrc98S75uJ0lp2YTN
	 8/zm/nQ2/msuA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4983260C16;
	Thu, 24 Dec 2026 15:02:36 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id D1E1E3C4
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 07:31:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id CF56780F7B
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 07:31:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iXkxwM9Q8-zF for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 07:31:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 9CC5680BE9
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:18f0:1e00:4::4"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a00:18f0:1e00:4::4;
 helo=smtp2.infineon.com; envelope-from=takahiro.kuwano@infineon.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=infineon.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key, unprotected) header.d=infineon.com
 header.i=@infineon.com header.a=rsa-sha256 header.s=IFXMAIL header.b=N3/K+jb+;
 dkim=pass (1024-bit key,
 unprotected) header.d=infineon.onmicrosoft.com
 header.i=@infineon.onmicrosoft.com header.a=rsa-sha256
 header.s=selector2-infineon-onmicrosoft-com header.b=rnLIJ9lr
Received: from smtp2.infineon.com (smtp2.infineon.com
 [IPv6:2a00:18f0:1e00:4::4])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9CC5680BE9
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 07:31:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
 d=infineon.com; i=@infineon.com; q=dns/txt; s=IFXMAIL;
 t=1798097463; x=1829633463;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=ekwYEPw+1nrQAwZVzpFUxy+u2F3sN4PfTYJhJX23TVg=;
 b=N3/K+jb+rnR4/OhfGBkU+ywan/VKmzRpeNvCSTjVIad7ybVuijGNYaTa
 ++ZDJOEOLAKA+weRYsIVG1tv6+dtVf5NGjZjKmVoOqlz7djvQ8rQHKFUo
 MVTk6+4t9GOzhQQY2A6i4q452q7TbMOcAmKEst81MV09n5iw9xyG5mJ88 c=;
X-CSE-ConnectionGUID: 7LsnJIn+RriKbDvDuLEuEA==
X-CSE-MsgGUID: fFttIc3YTnaY+ur5BDXTPA==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="197394822"
X-IronPort-AV: E=Sophos;i="6.29,124,1794870000"; d="scan'208";a="197394822"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO MUCSE803.infineon.com) ([172.23.29.29])
 by smtp2.infineon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 24 Dec 2026 08:31:00 +0100
Received: from MUCSE823.infineon.com (172.23.29.54) by MUCSE803.infineon.com
 (172.23.29.29) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 24 Dec
 2026 08:31:00 +0100
Received: from MUCSE812.infineon.com (172.23.29.38) by MUCSE823.infineon.com
 (172.23.29.54) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 24 Dec
 2026 08:30:59 +0100
Received: from DMUCS0011.ifxdmz.net (10.32.24.69) by MUCSE812.infineon.com
 (172.23.29.38) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58 via Frontend
 Transport; Thu, 24 Dec 2026 08:30:59 +0100
Received: from AS8PR07CU003.outbound.protection.outlook.com (40.93.65.52) by
 ifxsmtp-edge.infineon.com (10.32.8.117) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 24 Dec 2026 08:30:59 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=infineon.onmicrosoft.com; s=selector2-infineon-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=g3v3Ea4eSb0kp8SnGf/miLbdkg5wrCCUnD/QtIe2ttY=;
 b=rnLIJ9lr1PWBy8xGcns4xRaDlejMOhKXhstuJPPdY94kX++uGCPOxfnt4PANVMXs0ebudFuXGU0LzzqVi799aFYD48WAts8h2ZVprhQ9UKk6VxgFRVxltwN9HK3LDEviDvuT1hc4kmmYdnSDfwQymrVHoOAwOXzKZofQ/Q3YEEc=
Received: from MA9PR03MB672438.eurprd03.prod.outlook.com
 (2603:10a6:250:101::14) by PA4PR03MB7135.eurprd03.prod.outlook.com with HTTP
 via P2P; Thu, 24 Dec 2026 07:30:57 +0000
Received: from MA9PR03MB672438.eurprd03.prod.outlook.com
 ([fe80::bc79:b6b8:9e94:bb18]) by MA9PR03MB672438.eurprd03.prod.outlook.com
 ([fe80::bc79:b6b8:9e94:bb18%3]) with mapi id 15.21.0731.011; Thu, 24 Dec 2026
 07:30:57 +0000
From: <Takahiro.Kuwano@infineon.com>
To: <padmarao.begari@amd.com>, <u-boot@lists.u-boot-project.org>,
 <michal.simek@amd.com>
CC: <git@amd.com>, <venkatesh.abbarapu@amd.com>, <ashok.reddy.soma@amd.com>,
 <vigneshr@ti.com>, <trini@konsulko.com>
Subject: RE: [PATCH v2 1/5] mtd: spi-nor: Enable octal DTR for
 mt35xu01g/mt35xu02g
Thread-Topic: [PATCH v2 1/5] mtd: spi-nor: Enable octal DTR for
 mt35xu01g/mt35xu02g
Thread-Index: AQHdiI3GqZeXfalOQ06n6barJWhxsbdr4BuA
Date: Thu, 24 Dec 2026 07:30:57 +0000
Message-ID: <MA9PR03MB67243844105807EAAB7CEF8A269326A@MA9PR03MB672438.eurprd03.prod.outlook.com>
References: <20261210100300.974419-1-padmarao.begari@amd.com>
 <20261210100300.974419-2-padmarao.begari@amd.com>
In-Reply-To: <20261210100300.974419-2-padmarao.begari@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=infineon.com;
x-ms-traffictypediagnostic: MA9PR03MB672438:EE_|PA4PR03MB7135:EE_
x-ms-publictraffictype: Email
client-request-id: abf39cda-00f2-40b6-a106-abf9cddf873f
request-id: 9159449b-9458-4c53-fa75-08df618fd9ce
x-ms-office365-filtering-correlation-id: 9159449b-9458-4c53-fa75-08df618fd9ce
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|261223233116899003|366016|376014|1800799024|23010399003|10067099003|261021123027099003|261009223027099003|261021121427099003|261102123227099003|11063799006|38070700021|4143699003|56012099006|18002099003|22082099003;
x-microsoft-antispam-message-info: te0E+blGBFAS227wi9dPlOo5VpToCpEhavhtgFmktaSuZMLDOqFfSp2WZnoEDuz1W7CQRrVNG9NzYrdFSrdRvOucsRuxHxfQYLzf/XkvDAN7Eoi1fSR/jpTWpW7CPIrHgbuqCjE/8USFVv1LxeAjZ0we9RHHzVZdtdEH0WeBTWb1fe/AmgJCds68v5efzq6uIk1A2x0f1a7LvTjJZ1fZdR6+hWrq221/IedxrXomfP36RVSjXU91SWV7nN2kzayDp58+V5WMnoGLqNmDaqJkTToFbFmvWRNx2Ha/3UctGEsj+/YtsbMMKwOtZu0dNAOYc9NNWWrmVmiK3So1VKoOgyCQErZS2u9ijKS9jRuKuIG4f+62vGW2qtp6lHh4JjuE3UPqhsRGwNUFLKLFXevTlKj8ubAQZMVfytLd3JMBuL6PXK3L/oUmbG8Amh4hxVbmWbZcJJRA36Cmw9e+VYfBgJG9aqMM9vJ3sLTqDDtxqqo4umH+D7jeknZSykeDKHyyxOzC8tGwLytHy+L6evJDgSUR6uf5tY46cYURy5wwuZKYWiYdeD83YmaWFh0KZ6iHXJGrwxCLBJpcoY/LD594ajsY9AkqK1/ulvADNuJsJfOd0oMDNcn7dXhieqFP5RGabiQ5lkxsGPgYPZfs/beMma4z8tIFUmSVxTEO12T073U9c0sL8q3QkOkmxlUiksG9DeXfeyWXkSwVI5SVeMh4VGBNW0jtE9M0mC6z9BmJfbs=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(366016)(376014)(1800799024)(23010399003)(10067099003)(261021123027099003)(261009223027099003)(261021121427099003)(261102123227099003)(11063799006)(38070700021)(4143699003)(56012099006)(18002099003)(22082099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?SK/bMRocj1Z31wJqhzUeyp4nuyn8PZp+tGuslp1OGb9n/JSx26zCjaHzV/Xp?=
 =?us-ascii?Q?qd9gcr1g6YZXoFo61nUPFWQUi9AvBdHwGh48jSa2Eura2BMEWVCc8za6aaTx?=
 =?us-ascii?Q?4gJR2RdVzVufQ+zPedGO3E4NlCDLSx9nM3xMNIQoIPIqdjUwHaMCr57pxtXy?=
 =?us-ascii?Q?68mgGljI524E9ZU02PLsoC8hYLXUixtEplANIv7sG1W7esADiXHLRLcRt/uC?=
 =?us-ascii?Q?NptH+qL5qRIBBoga4ORWQFKUwJ3y/2wPFkmZeGASlQ/8Ci0YyrgCdp+cIZN1?=
 =?us-ascii?Q?faletTLSzGujsQXml+xtd/Ht5hqXXrdA1rJAJRvvwUvMi84Z8NSSamp6MLhs?=
 =?us-ascii?Q?Rgg6adpoHqTsBA7yQY4nowuEZlhYxY93yC7imJIGPrFjsUN44JKXI0M1p0Lv?=
 =?us-ascii?Q?mS4vvKb4+gPCwiq+d8wBZiFQXUfYK7sGoNt85nbqeAajrpZuTXUpALUaSa6+?=
 =?us-ascii?Q?iwMQBs0wJsrquaKSeMb+hJoh/RSHCCeAMcz7iissKLI6wgMRi+pvF3em0iqu?=
 =?us-ascii?Q?u8xyuK8ecUTZiN845tzpKnusuNKI80axPetdtBDWQhppn/WrnhtOP8Ix0EXU?=
 =?us-ascii?Q?aHw+Ebem8MhrfKLZz6gVdGG2aTR91/r9tBVobDzWEFGQmsiwH5Jk+8966A7S?=
 =?us-ascii?Q?kl/x1WxmhIRzPblmYpoaLmxrr+BDpn9NGJTlJa7diY2dmp9ZXPGM1JViYyN2?=
 =?us-ascii?Q?7724fA+YdImv7bB01L8zDJCqVu7JqtuZhzRqRrDvbkt5kZq73NAuakmX1VrX?=
 =?us-ascii?Q?6YXJBP1GO6TpIOTwnLOYu4q2nZJUZr+P4b5u2XAa6tTZCJY+am/aZ6hrxxga?=
 =?us-ascii?Q?KZU5wufimqrCWVT8kEO8R5gOjfaUjcdux7D8FAk9e1x11UsLIxRsPe0bC+/n?=
 =?us-ascii?Q?47dbWHlAgVaMaqBVBnFhZux5CKU1Ym3oN8GtBMfBNCXYh+qrt30WkJ0q14fC?=
 =?us-ascii?Q?E/f7G2AwOmSDrnL7JUJJXLP6lX2yC33HUmiPSP2IDzGONNhH7a6Man9k4OKs?=
 =?us-ascii?Q?UrcrOazlZlLtG6NtDdSAUIsvUKzf+/azYrbt5cCc7LprpAYO1y2YICDsFNXS?=
 =?us-ascii?Q?KS83jnZLttHnmfbDhSxBSww03y7H9fmHy/72qy7IKeyeUVVLJl/cMHRIEiHy?=
 =?us-ascii?Q?K2liOBAdgowf4vtZ19Ub5iJjAakXAdId6cWy3qh3bGPgl61uRgU+W1jHFgWy?=
 =?us-ascii?Q?kekKh/TEvwXDHZvicm5p5+3gSttbjcIG94MW82GoQXfJTVXdcr1s1mLfxkpe?=
 =?us-ascii?Q?o3gaDQh2l2S8MkG02vupULHKkqQSM2NtvRtgq0TzQ6NtTJpT+uiDGykJ2n1t?=
 =?us-ascii?Q?cj7vKoRBLG69yXzBjZ35NHXNK8Dn7Cc6QzPnR/H4EmYp0MaFBejmVEy8zQJP?=
 =?us-ascii?Q?Yix2A1o2fo4hMhF9pTZxgQocE11awoX6Q4ZgIB5BpU3BoMlO80I14Fzvyksk?=
 =?us-ascii?Q?b4/LAoqYJbEq8q+8q8x2JYrkSkeFGS/aZsqF5OFx4UC+/woRm+QZS3KAxTVj?=
 =?us-ascii?Q?ORTkJ5zvm0hn46KeDrBB18SPMUROGE2Sy7poTAKAQyZcxYMHkahe0MOHv2h0?=
 =?us-ascii?Q?AGvUJOSxk2N8VB0YJJGGdz5dKwD/RiBXgSLsFdbY1Cd1avYwT6kRZMhb/Kjb?=
 =?us-ascii?Q?2vLLuyH9dbPOBLE3M55NotxNrqdGd6mCTVFYs9zCMrsNTg+M9rffNQ7Srj6/?=
 =?us-ascii?Q?S8Y8LoGul5FrFYLZ/WzdzjdEw2Zw0suXBbFKCrRJAPzj7UJmRnlEl0XsIf/8?=
 =?us-ascii?Q?gJB9b2TSRCRrFplQB3fdmH6vgETMln4=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: EFiiXf7tI2rhqlIwEeYkPjtuB5+hjDKzP7fqajILNAg+AMZ+AXbrldiQfcoK9tEOjQAmU86Mwv9IRSEKrp12cSb3kuYu6OLdU2Y0FOdeBa0SNX0QBi6+OG3RVEevh+Ddc/CS86aQPtr6a27z4aOgvPayIj2KTTmkIilSzV/jRM7zO0eAMuWaPVrloPK9tMdoCxycoFeOW9kIBz1uMEiZfYa2+D7jkCKcx68nnamOtxeGv90xKfD//22r3qONFNjLbi7gA9cgPp4G35Q+iuU4Kbm8DKb9VTuWm9Y2/5qe6/zgjKx0hk2hA4E8WrPtSFh+lcqjUPK2S34qcXCmhUIJsA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MA9PR03MB672438.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9159449b-9458-4c53-fa75-08df618fd9ce
X-MS-Exchange-CrossTenant-originalarrivaltime: 24 Dec 2026 07:30:57.1897 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: eeb8d0e8-3544-41d3-aac6-934c309faf5a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: MXiOxbV5FV/cewXdtSNma+uPOH35PxF8fcThKpsD9DBBvDzhlXYPrAQCnnvVJX4XP7kyqOXy7Fi0mymg5VzogYtd0wA/PbbvgjpQ9tTLUxg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA4PR03MB7135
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
> Add the SPI_NOR_OCTAL_DTR_READ flag to the Micron mt35xu01g and
> mt35xu02g flashes. Also move them under CONFIG_SPI_FLASH_MT35XU, so
> that the driver can apply mt35xu512aba_fixups to them.
>=20
> Signed-off-by: Ashok Reddy Soma <ashok.reddy.soma@amd.com>
> Signed-off-by: Venkatesh Yadav Abbarapu <venkatesh.abbarapu@amd.com>
> Signed-off-by: Padmarao Begari <padmarao.begari@amd.com>
> ---
>  drivers/mtd/spi/micron-st.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
>=20
> diff --git a/drivers/mtd/spi/micron-st.c b/drivers/mtd/spi/micron-st.c
> index 9982e9d660a..994709d1b6f 100644
> --- a/drivers/mtd/spi/micron-st.c
> +++ b/drivers/mtd/spi/micron-st.c
> @@ -39,11 +39,11 @@ static const struct flash_info micron_nor_parts[] =3D=
 {
>         { INFO("mt35xu512aba", 0x2c5b1a, 0,  128 * 1024,  512, USE_FSR | =
SPI_NOR_OCTAL_READ | SPI_NOR_4B_OPCODES |
> SPI_NOR_OCTAL_DTR_READ) },
>         { INFO("mt35xu01gaba", 0x2c5b1b, 0,  128 * 1024,  1024,
>                 USE_FSR | SPI_NOR_OCTAL_READ | SPI_NOR_4B_OPCODES | NO_CH=
IP_ERASE) },
> -#endif /* CONFIG_SPI_FLASH_MT35XU */
>         { INFO6("mt35xu01g",  0x2c5b1b, 0x104100, 128 * 1024,  1024,
> -               USE_FSR | SPI_NOR_OCTAL_READ | SPI_NOR_4B_OPCODES | NO_CH=
IP_ERASE) },
> +               USE_FSR | SPI_NOR_OCTAL_READ | SPI_NOR_4B_OPCODES | NO_CH=
IP_ERASE | SPI_NOR_OCTAL_DTR_READ) },
>         { INFO("mt35xu02g",  0x2c5b1c, 0, 128 * 1024,  2048,
> -               USE_FSR | SPI_NOR_OCTAL_READ | SPI_NOR_4B_OPCODES | NO_CH=
IP_ERASE) },
> +               USE_FSR | SPI_NOR_OCTAL_READ | SPI_NOR_4B_OPCODES | NO_CH=
IP_ERASE | SPI_NOR_OCTAL_DTR_READ) },
> +#endif /* CONFIG_SPI_FLASH_MT35XU */
>  };
>=20
>  static const struct flash_info st_nor_parts[] =3D {
> --
> 2.34.1

Reviewed-by: Takahiro Kuwano <takahiro.kuwano@infineon.com>

