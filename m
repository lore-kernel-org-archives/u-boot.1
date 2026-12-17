Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45A59606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 05:44:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=iy6xNBw9;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=HbqQZ6Hs
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 16FAF60B49;
	Thu, 17 Dec 2026 05:44:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id u6e5Js1wfmEc; Thu, 17 Dec 2026 05:44:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6487560B2D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797486296;
	b=Qj3FqqVnS2QFUoUUozyGLSlRkygeDCT59aObw7EhQQjXKOI1Qq4vqX2Bq1ekum8xeTKx
	 6TFqc758n94Z9XRMmZecX/hAiCBOXjaTTIx6P6krJXhu5MsVV04tfVJsr8J5iksTREQys
	 tzpYuUrswguHvHDARJEm7ZLQoMmdp/eE0fDtCWRBX5hsMij/yyTgSCHJmhA9AT8qmlZDR
	 tFvtJL+vKxzwEUQesQl4QzF32AUYRiATV8VnKhAxU4bsFTior8nZ5LY9jGrEUTIBUjnm8
	 MNRpJHchuAvxRXqyqbobWrd0+oNSkOXgv4RyjmlgjWkvliZ6aimVLRT4uFZIuU44qmw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797486296;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-atpmessageproperties:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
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
	bh=me3uZYawylNv7yA6klCao3LJOH0D6HTH99nCgIV2g80=;
	b=Pk8Z/ZNUYqUng4Ihnh6M6P/+0f0AWW3Z4Y1i6dIXQBZtaDHCvOAox3TLLV8IvpibxN0a
	 ZPYLmXbegmKCJ54igyuHxgnl3SbaIGi4IUv59xbwPIezEIbFxW8p0hF0QhDImeHg8EBRE
	 bIeoyanB6edpW8gaWbBPor6d51t0RkpK7CPz1mF8kcOvhZFmVtt8FphLo0EHiLbkC7QDr
	 zNJzC9GVwcMuyA5n9p/VXBpDqGg6ytCL4U3Auy4TxQ1BB5h1j91xgmTu9zw8w4MUtWFNJ
	 FJx7/IC0sQPzSde3WtfQV53Zja13vpGGZr7pjeevpzrArMbgTIAaUQA1GPwYUnd5YJg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797486296;
	bh=me3uZYawylNv7yA6klCao3LJOH0D6HTH99nCgIV2g80=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=iy6xNBw9HLEZRtDM9F08LVb5Hyc41JZq86P4rBR+Amo1CZaAHJ8lpQM0fe9d9sOkE
	 zBm+jWKxKYaT4adwXpTVPwAtGIx5KuX5bCypyYvfaK9mdEy2TsZ89TBEjkVnKt5aM7
	 bj9FYgPn04U5od48XBbt1cyyGOE6ngxVrM8UL3rbjA7ZNp6jBpgQCX2wJEiL93VDkT
	 6QcSUx9B12iW5LJf2ekZnKUuA8rpOyoGtGBInMHJoGJvesc3UBkqgJWUsJ08SR1GWw
	 mUqEViTDOjNoG83Prz3arg/lUABCneBF0Vwr4EOYV7YncFH8ROPW1q/XkekhltpZyh
	 Uz+b+Kp3TOtLw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6487560B2D;
	Thu, 17 Dec 2026 05:44:56 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 2ED08E5C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 05:44:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 20CFB40C14
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 05:44:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AgawpENq2GaQ for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 05:44:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D126840BA6
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c110::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c110::1;
 helo=bn1pr04cu002.outbound.protection.outlook.com;
 envelope-from=boon.khai.ng@altera.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256
 header.s=selector2 header.b=HbqQZ6Hs
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c110::1])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D126840BA6
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 05:44:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=me3uZYawylNv7yA6klCao3LJOH0D6HTH99nCgIV2g80=;
 b=HbqQZ6HslR4qE/PqnauaT+W3jJs+G7oHgsb2aNhXx+BvuTJGx2Rswo1MayaCxAfpfX2DSYL3P33KA88piFnE0lVkmLrDCxWuZzDZTYZ+1jyncPvdQKgva7f8BKNtfI2eeWPra4qnj2TeTtufOdCQlqxPvesWRxiJhHYxKFqPAhIEKencbx9luY6z/8sdHHPkOfqVjKOQWG4coXMpeKQjT+GAOAlbq38vCZpWqevJjMSPLeHlAO+LiaNlq7C4aoAF6xjKL6CPO7AXd5QdiVrHScfw9vXjoBjv7lX0VVBkSUghkiQvfbc8C2fhay1k1y+etCZvfSwOlLs+ahAMgfgAyw==
Received: from SA3PR03MB7187.namprd03.prod.outlook.com (2603:10b6:806:2f6::11)
 by CH0PR03MB6049.namprd03.prod.outlook.com (2603:10b6:610:bc::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 05:44:47 +0000
Received: from SA3PR03MB7187.namprd03.prod.outlook.com
 ([fe80::7000:d55:b39c:2e53]) by SA3PR03MB7187.namprd03.prod.outlook.com
 ([fe80::7000:d55:b39c:2e53%4]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 05:44:41 +0000
From: Boon Khai Ng <boon.khai.ng@altera.com>
To: Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>, U-Boot Mailing
 List <u-boot@lists.u-boot-project.org>
CC: Tom Rini <trini@konsulko.com>, Jerome Forissier
 <jerome.forissier@arm.com>, Neha Malcom Francis <n-francis@ti.com>, Romain
 Gantois <romain.gantois@bootlin.com>, kongchen <3305708832@qq.com>, Johan
 Jonker <jbx6244@gmail.com>, Anshul Dalal <anshuld@ti.com>
Subject: Re: [PATCH] net: phy: add MaxLinear MXL86110/MXL86111 driver
Thread-Topic: [PATCH] net: phy: add MaxLinear MXL86110/MXL86111 driver
Thread-Index: AQHdeuuuAR9jHf+sPkKfY+xPjrzwordBRXch
Date: Thu, 17 Dec 2026 05:44:40 +0000
Message-ID: <SA3PR03MB7187C16E12146CF61E20E4DEB4412@SA3PR03MB7187.namprd03.prod.outlook.com>
References: <20261123014037.29613-1-alif.zakuan.yuslaimi@altera.com>
In-Reply-To: <20261123014037.29613-1-alif.zakuan.yuslaimi@altera.com>
Accept-Language: en-MY, en-US
Content-Language: en-MY
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_43f0520e-0011-44d3-b6f7-0e705cf4078b_Enabled=True;
 MSIP_Label_43f0520e-0011-44d3-b6f7-0e705cf4078b_SiteId=fbd72e03-d4a5-4110-adce-614d51f2077a;
 MSIP_Label_43f0520e-0011-44d3-b6f7-0e705cf4078b_SetDate=2026-12-17T05:44:40.086Z;
 MSIP_Label_43f0520e-0011-44d3-b6f7-0e705cf4078b_Name=Confidential;
 MSIP_Label_43f0520e-0011-44d3-b6f7-0e705cf4078b_ContentBits=1;
 MSIP_Label_43f0520e-0011-44d3-b6f7-0e705cf4078b_Method=Standard; 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA3PR03MB7187:EE_|CH0PR03MB6049:EE_
x-ms-office365-filtering-correlation-id: 7472fdb8-8130-4e6b-600c-08df5c00d85d
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|18002099003|55112099003|22082099003|38070700021|261022105027099003|10067099003|261028144727099003|261026140227099003|11063799006|56012099006;
x-microsoft-antispam-message-info: yuFhf3nwEXRZ+kVWGgJwKLTez2xMiLcghFmc5bB+j/dLFYKv4kbkAXdpMzCY8cAdKEyBxBt5zVKfWXE7BSCzZo1B0tsqMnnbdDrOFgQElJevMADvSjxMpt3BtWIoFA+TQh1tWAv7PErVF1xr9iHtmrxXMlNwmwEcDuuWd+Ec4cchz95rMFkEp5dzrFTPCcaXj645HZc2jBwktFFV3q8s/vRAyAJ/vibF8TQUCKmQdlF0sVSILInWuImcbTDay/CXdNsueBcQN9ZNyUjdpIw2xtLOgLXDtBzhdmIpPxAqMRM4ovJHwffD1xO2Lt+9CiMF40QcSKlzed5Ousk63u4JyCPG6VjEUud9ziJfD3+1op7LX+3LToCCvI1lMbJQ6JPMQqQGA8FzaFpBBBnJZYWI7B3T/zEjTEsYBJnKyuTKKQ5DQ5/R697xK0ZCFt7Fb0v4kkBRoo/4ZZh5OrhmCh7UfSPEZZld3b4L39YLkbcuumoVZYr5QhwALaBPeERUohwZ1uPT7KuslK7vIelmHPxNU4V+/ddgdFNPkUcW6+qXgOs3ITSE67D4KM9CklK+lFr6DJZkiINc1P2ad0QEJdX7zlS4ubCd8nMCLPCbQ9ZttNAisnn8twtCIRkA2w7582h63B8l4CekuK3iLDnMdRJ1o17sNK1ZphjJzZnls4g9l2vjSYsjsbwi8NHuQ3KR4XV7O1LhzNVeEh6UrL+50580YQL5MNvIu18mwJ6T/rpphiM=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:vi; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA3PR03MB7187.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(18002099003)(55112099003)(22082099003)(38070700021)(261022105027099003)(10067099003)(261028144727099003)(261026140227099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?HLkUftGU1qH4xmX85JfLdo6aOxwd5wx1p7nkxWG3nwSFcqAXMVAFgQKrsE?=
 =?iso-8859-1?Q?9XOHdux/fYQDHNmUktO2JRgG9v1j7UiMrbSGSIis8EFylQ6XihTeIDE9ZT?=
 =?iso-8859-1?Q?WJ1m6rI5JdLwsqlMuRA2SIXJY8LN4V+HtLgH2v+k5Uv+yy8hN6reLL8emy?=
 =?iso-8859-1?Q?lXncZcvLSf6z+JREAw6PGiMYtZIeOWxfkNT9FOpOgvfQaSL03rgnYLBTf9?=
 =?iso-8859-1?Q?08ZREFJ402tx85EVzlokzfbJUUH72g0TznJ3V9xT3xJMpVRk1vR4IrwA1l?=
 =?iso-8859-1?Q?K5aihPnBqV2ZUDkA4PojFxILSydzo/9xvtkw8ROP42k6WNj4MXum0omK9L?=
 =?iso-8859-1?Q?YqQkBBJhmJH4va2qbNc/pd98TsBeanrygUr6gyyMRQUM2XQgXrN/wqnpw2?=
 =?iso-8859-1?Q?nbOGbbR1VYImVqLzz7Q43JijRjQY4rHavnVMzUTKY+Lg5C1YgsHjtTYIOu?=
 =?iso-8859-1?Q?EtJFBZG/vynVEKQOaZd5o2rscg0IqLo5kjJSN4RvPSwIpcO43dcQlAbgCS?=
 =?iso-8859-1?Q?rxRQemgMkG81SRbkPiCYsyrzbtZciQcKpk6QYyKxL7ki2oQYPjaIGoJAJc?=
 =?iso-8859-1?Q?zYJgYGxttnqsok+QTCyWtkcnWyeU5o5BOOYo3K8cTHL465+viv1X58JWHN?=
 =?iso-8859-1?Q?Iv26Iqj3L4T9rRP0K/g+TVkhxt+ErYA0Tb69/+OX5Uzb2JC9M75yKC9Q3b?=
 =?iso-8859-1?Q?kWDhLscHxpPScuI7DN/Kuy20ukMnjmHJjFnjdfvo+jUkCTSPbnFp8rXkHM?=
 =?iso-8859-1?Q?tnDgJrO2pxGn+BAqIMfLN+k+CnkiQXpOp7T8e3E/E1DK9KQ+6HGRczEUpR?=
 =?iso-8859-1?Q?bqha7H1ysyeIA1ZIVrWYHTAxJH9qouB8Q3zCm8U59h4INmYWnFTK1YfhEF?=
 =?iso-8859-1?Q?RoHWdYQQqhPj9lQrniocfH7ck7/dI+ELDS1wbVlmvdH/in0hPOSuRAyRJv?=
 =?iso-8859-1?Q?8S3rCijm3CKRQYsdqhcPH/phSJl00yIoHKWgQEIJmbYMLp+5ODDW/XR5LG?=
 =?iso-8859-1?Q?8/Smm1RUsh7b1iWdrKG453EI1yEAMH3dISKi8gnhy7d8nn+KzyO5MjflKa?=
 =?iso-8859-1?Q?aiylvxHhMK3D+NrD7mYZm7EGo5npG1SNZB/hKWee+ja4jUx3k4/PXHGAt1?=
 =?iso-8859-1?Q?GXCPSL2C9d6IB/mQUEL+Tt1CAgCTnGo5a2aVBHt2PM2tM9OYO7mf4qxLwQ?=
 =?iso-8859-1?Q?dVXzOicxxcfgkzK3p+KYUUGk2kDzdKuDQphlv0u+f1IN3+/SjWfwqiWR0M?=
 =?iso-8859-1?Q?mbWhY2UlfyriTebqEZbt1WoUJaeUmgs4S0htg9MHFNf+n5PMc9vgvYm8kk?=
 =?iso-8859-1?Q?DNSciKxYben//fnynhuAhJyfJz+IdAgEYD2eKzB6COJbuov8Gmy9QRMP0B?=
 =?iso-8859-1?Q?MrrAvXwbnXWoNhxQMgV5+MKXrwmiO7027sDEztj9RK8lZ/s+kTCjtsadJ+?=
 =?iso-8859-1?Q?EJaRvA7PGwP9DZHqWcauDbRjMf+zzviG3UaBDQ8+T9jY55CxUBIelVNh2r?=
 =?iso-8859-1?Q?r5Apr0YHHh36De5km7vGn07Y88dm1pdYhGzYn+pSvSNgWn7UlGXudHhaPv?=
 =?iso-8859-1?Q?edaBK2U7+CB4M7mCO2SNCt5Upz1AOqsmxg8uY5+6k28smv6RL+HTyn+HBg?=
 =?iso-8859-1?Q?F931EwuRcvUxT75qmYl4840ErR5e4UHGKw0gWfBJToNYl6HoKBaUFElXST?=
 =?iso-8859-1?Q?pmZOwGcnKhd7hlqOKi4RnqfYdYQhxfYirhIKkwBI72o9TKmwuzG4kgSSix?=
 =?iso-8859-1?Q?3D6ws9d3W45rKIrO+r9UrMbZv+4Edf4kndEbvx9aBgJVCLyXFNHdEryuB1?=
 =?iso-8859-1?Q?VKCipHy9yHxYf8sovZelteAoMj6JgOo=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SA3PR03MB7187.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7472fdb8-8130-4e6b-600c-08df5c00d85d
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 05:44:40.9590 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: B0nQTwa1sF9c4t3iai4Naduj+ynuq2fMNKVvBMPMo5dfZUywR8Qud/zZaHwGcFFt0gg3vQ1Kox6beKJQjFS45w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR03MB6049
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Tested-by: Boon Khai Ng <boon.khai.ng@altera.com>=
