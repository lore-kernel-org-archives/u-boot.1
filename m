Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEE2B606A320
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 16:10:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=XKH6q7LO;
	dkim=pass (1024-bit key, unprotected) header.d=ADALogics2.onmicrosoft.com header.i=@ADALogics2.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-ADALogics2-onmicrosoft-com header.b=Yx4qycKW
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C26A96087E;
	Wed, 16 Dec 2026 16:10:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 156vwVkqkk0l; Wed, 16 Dec 2026 16:10:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 17CCF60884
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797437431;
	b=F9CIqsy4rhP0dLMOYcqNlZ46cqrsChy3Wr4dCe+tm5h86NxYk9jNyJ8aftxiSO6yIqRf
	 ozCNwRpDCNf27S17txyUNCuU9n2cbIjRq1yvCMS+Ei/u1TlsEzhea1VknzV7us1WUMeZv
	 tbg4nOPZmfAE8ghpVkN7AcdngoHYAfmA5vOI1v2ZL6dzlkQmqm/amlO57QsKDDlXra1M+
	 ifF8LXBsWZREdmb32hjrC+lWxUCCByd4NRsd1xrfBYTITrueZBpC00ue3cW+zxxXuQHvq
	 PxCcudNyTz2vZU/m93zVsAUe5S1a5Pn3ZAvRWglYHEul1jHDDkOTiiuJoPB+3us1QCQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797437431;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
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
	bh=Q0JketVF4jx1uI+dsMmEMupg2Cg9z/EWrJoEuPlLrQ8=;
	b=PfJxOIiRYCxVyVrpaUAo+CjRMScP3kyqzkfj27hK8i8IWVQHL2ZirO0v1XAYxfPTrMSZ
	 6raDIT7Zyo/N9J8d+mxUHmhhDjrXrpzJeuG8ss0mdEE/gUpwDBFhRWb7CJdWOwI6baKhr
	 3lTy4E+yaRB5T8fgjVoS6eybza0y7lMnFjX1I4hGbY1uF4d9w24OPjUdFouB09qanf/X/
	 33zrWa6DovD5TRoTq6jQp90duj9ITZDGHRjeytEloQunTOjoJRO2Z/rytZvIjFbZtxXym
	 pa26o8bBZx+DuEKGxRXbvvmcPmsWUMm4U4AtBW5Ljk8zLR+qJkln0Jy2LXGRIiBcqJg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=none header.from=Adalogics.com;
	dkim=pass header.d=ADALogics2.onmicrosoft.com header.i=@ADALogics2.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-ADALogics2-onmicrosoft-com header.b=Yx4qycKW;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797437431;
	bh=Q0JketVF4jx1uI+dsMmEMupg2Cg9z/EWrJoEuPlLrQ8=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=XKH6q7LOW3B1cJ/WJyeAqBXThiBAYDMdPEHaR6oDkLiXLuu4hRoxBYIZolxAqv74/
	 cEEkbDphJHAzJQvi9vA/VkpXiAqFgspKMi9P0DSoqhyqCBWeuelf08OTktOGO4VnbP
	 8pN0xF7dFpmpLvZceuM7xShikhKRj4vwtPM8PHp8Qz6+J5VAGuxT4eTxhjMY+btzwO
	 AmTtEuD2CNV6BxWH2Kw0hQT/LQ4Qi7K0KEkE2jlEIM5oOvguiDhOX9+oMVxTA+K/dp
	 Kxg8iPAycaibrkCpBqr8P2REVZO3n2buypgSqQcqcCYZ5HBGjkG91o3Kiorli7JWxN
	 R4EksKvP5TGuw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 17CCF60884;
	Wed, 16 Dec 2026 16:10:31 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 3B99D372
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 16:08:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 20CE060A92
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 16:08:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8PGsPG1jsWqt for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 16:08:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A0A5C6087E
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c205::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c205::3;
 helo=lo2p265cu024.outbound.protection.outlook.com;
 envelope-from=stephan@adalogics.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=Adalogics.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=ADALogics2.onmicrosoft.com
 header.i=@ADALogics2.onmicrosoft.com header.a=rsa-sha256
 header.s=selector2-ADALogics2-onmicrosoft-com header.b=Yx4qycKW
Received: from LO2P265CU024.outbound.protection.outlook.com
 (mail-uksouthazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c205::3])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A0A5C6087E
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 16:08:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ADALogics2.onmicrosoft.com; s=selector2-ADALogics2-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Q0JketVF4jx1uI+dsMmEMupg2Cg9z/EWrJoEuPlLrQ8=;
 b=Yx4qycKWc5Y4b2lb920AXpqAxQe5NfDf07RbzHb8YscZLB7nk9bn/YfN1ytkr9MCOoyfRDgXOxBLBhyaJG+/mMamI7lBe5f4Y3rhCODioWq1TuEFv1yxqwXsfmExSko6b2gb/0CU/mZTELtNybDeiiS2+gUxZyZmUbNFU/qPP0I=
Received: from LNXP123MB2075.GBRP123.PROD.OUTLOOK.COM (2603:10a6:600:da::18)
 by LOAP123MB8391.GBRP123.PROD.OUTLOOK.COM (2603:10a6:600:43c::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 16 Dec
 2026 16:08:44 +0000
Received: from LNXP123MB2075.GBRP123.PROD.OUTLOOK.COM
 ([fe80::4fc6:6155:6a5b:ab31]) by LNXP123MB2075.GBRP123.PROD.OUTLOOK.COM
 ([fe80::4fc6:6155:6a5b:ab31%6]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 16:08:43 +0000
From: Stephan Lipp <Stephan@Adalogics.com>
To: Tom Rini <trini@konsulko.com>
CC: "u-boot@lists.u-boot-project.org" <u-boot@lists.u-boot-project.org>, David
 Korczynski <David@Adalogics.com>, Adam Korczynski <Adam@Adalogics.com>,
 Security-cvd <security-cvd@anthropic.com>, "mkorpershoek@kernel.org"
 <mkorpershoek@kernel.org>, "glaroque@baylibre.com" <glaroque@baylibre.com>
Subject: AW: fastboot `oem partconf`/`oem bootbus` command injection via
 unsanitized parameter (ANT-2026-CB03SYXD)
Thread-Topic: fastboot `oem partconf`/`oem bootbus` command injection via
 unsanitized parameter (ANT-2026-CB03SYXD)
Thread-Index: AQHdjT2wotuymg3ixEukId+cJFAbn7dfu8eAgAAY66w=
Date: Wed, 16 Dec 2026 16:08:43 +0000
Message-ID: <LNXP123MB207519EE2E4E58B933341D3CB95E2@LNXP123MB2075.GBRP123.PROD.OUTLOOK.COM>
References: <LNXP123MB2075EFBF7A95E39FFD159BD6B95E2@LNXP123MB2075.GBRP123.PROD.OUTLOOK.COM>
 <20261216143835.GT3263933@bill-the-cat>
In-Reply-To: <20261216143835.GT3263933@bill-the-cat>
Accept-Language: de-DE, en-US
Content-Language: de-DE
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=Adalogics.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LNXP123MB2075:EE_|LOAP123MB8391:EE_
x-ms-office365-filtering-correlation-id: a741a91a-13ac-44b4-3efe-08df5b8edb8b
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|10070799003|4143699003|261022113327099003|261026121527099003|18002099003|22082099003|8096899003|38070700021|56012099006|261009223027099003|10067099003;
x-microsoft-antispam-message-info: LIdyyjLILD0WU/h/XirZPSEieghRCgTQRkYyfcjPpkvg34hEHT0S9rZR9y+nQflJdyEGxSHPAT5RshZke69u52VLNMnKZv2gWxkpJ7lAr7HPVmuc7oxxBnw7//0SKgJCsnTnxC7O+gmu/GyTKi3aLyhkJ9l8WBVO0mAHc0sgOXrwcLZ3Zg2mWO9C1NVV/IowZcne76JbxK0U7GaDYRdvz8SyR52kPJ9n6NZo14GotnWWzaPFwgIRaTHQa9LJCZ13JmQUONLe3ct9jGT2onuYEQwu8qWUYlbDL4k9mz3yk9MVwVSuLO4YHQg/8Fd7MWoLxaAhz4f8CPYxeLmkSvqC0CtijGoZZ1By7RRT2yZA1mSHfEFWeYliVTBzXqO0fKtz8X28eSCNLqz8lRPq8Mtm2ddxLI0rD7ArWNEDMSnL91nHpWQgcYLmKJWAKLfC7H5sgNFFIiuvuWS4JngLGuVHbPOxX0PWpWeIWI1U5JZ67KKZGe185tjzeE6hEooB26PH9UnLMnw+CwN7H5Q+G3VdNYNHYE+wARDT7xPXVJXgFg/ZZjl89qRhhWRhYRgKzF095JR1OFH1HjNsp3u/BiGFsYugk7GJBh0qjTw8zYTdNGOTWXijZqsZVaxDvTzaXw84zEki5pjwnvXUZiR52UUaA3lz95nAtwW+CMvZd3E5nonUpKgS+PMdU91zHOdxb5zelK9PrHJRT3X4Az3CjOQgX2QG04ujXEvsMvUftlgWCAs=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LNXP123MB2075.GBRP123.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(10070799003)(4143699003)(261022113327099003)(261026121527099003)(18002099003)(22082099003)(8096899003)(38070700021)(56012099006)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?VA1LByWu7yEZ+Z7xFdAde9GzTcwY+/cQEtUVxoOE8Vzl8uYLv4v7WCQK03?=
 =?iso-8859-1?Q?GFHwGTUcjGI4ZB0pqDzd0NhogpjZ+UB7cGXWO4LfUdSx3EwBuPlfNtYVPI?=
 =?iso-8859-1?Q?Tq7LRvreFk+tyAahy/exwFmBySu7zMlyimVSKLX5nwnldjb6XLwSd0+I0Z?=
 =?iso-8859-1?Q?smgFyq2tjHdnwbDFFNj6VA1AdbYbxuOB9Xtv6BzqfA1nEC33if+1NzgRqV?=
 =?iso-8859-1?Q?fbk1P/hWalK8PPdKHbS1pfo4XhCgv7/Z9EdhM1hoEhKMoArl48uKWxecKQ?=
 =?iso-8859-1?Q?GBi7HWJ8O8Fy56LMMmnP7ytAl1hbTaIVGRCykWV8BRQQHdkq+yv6+7Rxt+?=
 =?iso-8859-1?Q?jl1ZUcK0jWmLv+JiTxbTRo7+e1oUOKsLVq3EUknfR/b7+ks3vevNZqWij6?=
 =?iso-8859-1?Q?OqAyMpEIAdiyv7hLUleb+sfsasxjnWsqRoaHMHvQFvBKdtxagfNvhhai9y?=
 =?iso-8859-1?Q?NKIM4BnhuvN5CVd5hSKup/Eo7Jy+JpCWxP5d5L9EnvX6m7NopJJBy3vs5I?=
 =?iso-8859-1?Q?1vF9OitswvM0zXftmqzPVwBjBSxapFg9JdMMsFT5qrtcmWn/8rSDOZ+tD8?=
 =?iso-8859-1?Q?swLqo8JoSwVaPKhsaLlZj2a4TGIHsVNhVdDEVVqvQ5JHuqj4VvCQYxlg5g?=
 =?iso-8859-1?Q?wE1dIsny8AuhWd4PjrtltfZZqactofa5VSWOHqnhPKV3ofM5I33W153kML?=
 =?iso-8859-1?Q?19hoY0T/ylSgFDF2la1W6ObJewqxnnJ6UgHPrxfriOT6KvLTFfBG6W9S2n?=
 =?iso-8859-1?Q?9IBo53I/mw29UN+qOKV7VE0lUzXZcv0TPwkpCoP4fa09YHlg+d3Ngf0rvk?=
 =?iso-8859-1?Q?gRFNR3XrNTtGTKoCiiCNkVSwc+1GbUWY2naNPcjQl9StlI/PVNYtadMy+c?=
 =?iso-8859-1?Q?oxdrkb9VUNEILTXK5h0815S1nh+telWVRO+zMFEbyJUmVjKHzq0Bk+bE1j?=
 =?iso-8859-1?Q?dEK3MBhxL+ZZpemIO8gCeQiZeYUH13uo1QRqFSUcMOXiF7oJzddSmwL+Is?=
 =?iso-8859-1?Q?Cr+UpvUyfEuGsq1wpkwqwuP1rZuP85tvE7KMqh2NCz2Kj0tGzcrbSqxmJU?=
 =?iso-8859-1?Q?ZEQlAz9ApVvnzQ+h0fBE1InPOyI4toS9Qk7yjM+I/yz2ET/OwJpUQYDmSl?=
 =?iso-8859-1?Q?mSNcGvaqjGQf7pO68sLz2mHFcecqrCviHnw7ErZLyuqXvBWIxanM/A2Z7P?=
 =?iso-8859-1?Q?/EVSRuVeV6P4V7IQM0cURI9Blr8xLXSCtMWf09LHE7zpVZVakc8/rjqHwi?=
 =?iso-8859-1?Q?yojK5DizfJpSwwKlV+Z7gdQyUTVi/4j5RPaKU0LvywSWqRlgh8JIFV/Pm5?=
 =?iso-8859-1?Q?Y9NshjuXQdWQRG56mgf8/nOFXeMR5dTJo9nCe85YQN5O5ZerLJVN+l2ACd?=
 =?iso-8859-1?Q?3P8oy9lbdrSnrtK559jTN+WTyGU37YJxOnR2eDFYDBXcJ2EgdUpZR4cX1N?=
 =?iso-8859-1?Q?k5lel/FK5aNlPtTn01+riLdqSbMMvT4tT3HG4ihom9QeyVC+4SXnQsNtWX?=
 =?iso-8859-1?Q?MJG0cR0d2Xd9rNMaR0St9XBIVOpRq+r9QjK4FpECRMuVsNbR/cRk69VlBk?=
 =?iso-8859-1?Q?rpB+frZaZjMTquh4uiTpEQkPmjsxkGo8DA6zVxc7ptS8eGDU7FDjikIwit?=
 =?iso-8859-1?Q?1sW6fUumiNC2LrQQOeG0SPkJF4UKlCALXqtPcAXPYiq2y4QXXDhvOh8E9W?=
 =?iso-8859-1?Q?YmICpYxwJfWAV0AcVO67lP6oU7Xi2+tblSKx4o+Xq+9u8haQlJsU6aYFyK?=
 =?iso-8859-1?Q?YurfqFnIMHRZaxEgxb7kBBDw5VqVETgiHmnvOcf6B4cRvmvuFi/ZgeJqF8?=
 =?iso-8859-1?Q?vYyrg86DulR58yL9SW9muyuN2pyOSlNxbUPFxKnAk9E6DsjpZonpyOzaII?=
 =?iso-8859-1?Q?h9?=
x-ms-exchange-antispam-messagedata-1: p9coznIIbCawhKuE46HV2RCu6P0My90keZ0=
Content-Type: multipart/alternative;
 boundary="_000_LNXP123MB207519EE2E4E58B933341D3CB95E2LNXP123MB2075GBRP_"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: Adalogics.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LNXP123MB2075.GBRP123.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: a741a91a-13ac-44b4-3efe-08df5b8edb8b
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 16:08:43.6124 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 4a262c48-49eb-487e-893b-c5902e6682ae
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: sd9bQWs7ItFrVggWUQWQi7YF4KL9ABg61jZwl9WGE57VG+qRaHGl+EyCzJ+LtleFHYkysM+qTp8nsvOSFj4tGw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LOAP123MB8391
X-Mailman-Approved-At: Wed, 16 Dec 2026 16:10:29 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--_000_LNXP123MB207519EE2E4E58B933341D3CB95E2LNXP123MB2075GBRP_
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

Hi Tom,

Thank you for the feedback. We'll have a look at the patch documentation an=
d try to work out solid patches for the issues we've identified.

Kind regards,
Stephan

________________________________
Von: Tom Rini <trini@konsulko.com>
Gesendet: Mittwoch, 16. Dezember 2026 15:38
An: Stephan Lipp <Stephan@Adalogics.com>
Cc: u-boot@lists.u-boot-project.org <u-boot@lists.u-boot-project.org>; Davi=
d Korczynski <David@Adalogics.com>; Adam Korczynski <Adam@Adalogics.com>; S=
ecurity-cvd <security-cvd@anthropic.com>; mkorpershoek@kernel.org <mkorpers=
hoek@kernel.org>; glaroque@baylibre.com <glaroque@baylibre.com>
Betreff: Re: fastboot `oem partconf`/`oem bootbus` command injection via un=
sanitized parameter (ANT-2026-CB03SYXD)

ADA Logics Ltd is registered in England. No: 11624074.
Registered office: 266 Banbury Road, Post Box 292,
OX2 7DL, Oxford, Oxfordshire , United Kingdom
ADA Logics Ltd is registered in England. No: 11624074.
Registered office: 266 Banbury Road, Post Box 292,
OX2 7DL, Oxford, Oxfordshire , United Kingdom

--_000_LNXP123MB207519EE2E4E58B933341D3CB95E2LNXP123MB2075GBRP_
Content-Type: text/html; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

<html>
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Diso-8859-=
1">
<style type=3D"text/css" style=3D"display:none;"> P {margin-top:0;margin-bo=
ttom:0;} </style>
</head>
<body dir=3D"ltr">
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
Hi Tom,</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
Thank you for the feedback. We'll have a look at the patch documentation an=
d try to work out solid patches for the issues we've identified.</div>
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
<div style=3D"font-family: Calibri, Arial, Helvetica, sans-serif; font-size=
: 12pt; color: rgb(0, 0, 0);">
<br>
</div>
<hr style=3D"display: inline-block; width: 98%;">
<div style=3D"font-family: Calibri, Arial, Helvetica, sans-serif; font-size=
: 12pt; color: rgb(0, 0, 0);">
<b>Von:</b> Tom Rini &lt;trini@konsulko.com&gt;<br>
<b>Gesendet:</b> Mittwoch, 16. Dezember 2026 15:38<br>
<b>An:</b> Stephan Lipp &lt;Stephan@Adalogics.com&gt;<br>
<b>Cc:</b> u-boot@lists.u-boot-project.org &lt;u-boot@lists.u-boot-project.=
org&gt;; David Korczynski &lt;David@Adalogics.com&gt;; Adam Korczynski &lt;=
Adam@Adalogics.com&gt;; Security-cvd &lt;security-cvd@anthropic.com&gt;; mk=
orpershoek@kernel.org &lt;mkorpershoek@kernel.org&gt;; glaroque@baylibre.co=
m
 &lt;glaroque@baylibre.com&gt;<br>
<b>Betreff:</b> Re: fastboot `oem partconf`/`oem bootbus` command injection=
 via unsanitized parameter (ANT-2026-CB03SYXD)
</div>
<div style=3D"font-family: Calibri, Arial, Helvetica, sans-serif; font-size=
: 12pt; color: rgb(0, 0, 0);">
<br>
</div>
<div style=3D"font-size: 11pt;">ADA Logics Ltd is registered in England. No=
: 11624074.<br>
Registered office: 266 Banbury Road, Post Box 292,<br>
OX2 7DL, Oxford, Oxfordshire , United Kingdom<br>
</div>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN"><span style=
=3D"FONT-SIZE: 10pt; FONT-FAMILY: Arial; WIDTH: 483px; PADDING-BOTTOM: 20px=
; PADDING-TOP: 20px; font-size: 10px; color: gray" valign=3D"top" colspan=
=3D"2">ADA Logics Ltd is registered in England.
 No: 11624074.<br>
Registered office: 266 Banbury Road, Post Box 292, <br>
OX2 7DL, Oxford, Oxfordshire , United Kingdom</span>
</body>
</html>

--_000_LNXP123MB207519EE2E4E58B933341D3CB95E2LNXP123MB2075GBRP_--
