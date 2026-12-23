Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9263B606A336
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 10:45:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=XZCizpdT;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=IH6zuaC7
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D1F9F40B3B;
	Wed, 23 Dec 2026 10:45:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SwKXN_516JHz; Wed, 23 Dec 2026 10:45:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9D7BE40B2C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798022731;
	b=XMB2KMmy3rpi52+wd1nE5W/t3SRI0PdsLrvF2XTX84bQlLtoGxnOjUTZcDnI+o+6g5XJ
	 pda64rFiAY5xZlzYT90h8JZokR8zNpkAopU8tkFZfGwKZkjEQzsxHxMJnUZtoDoHTuUMc
	 qQIaCF84MI2O1S/gtkTfxEO3eOFB9W31kUMdAuiSiuWqoTr0Liof3eEBim46C7+b6obuP
	 cAJklrCj6qeQax3BXw8ibkd2VaRAmNqIrb3RIUtePqeus033UB0FlLMcFFV3fWEhmKvzr
	 PUDB7g09OYWVuUuabjMA+u9HsmlYgbU2JR1s0hfnwe5qXQCx2F4Yhl8ovpVn3+wk9HQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798022731;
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
	bh=7gKUhsiWf3rkBh0WtY7aglpsVIqWUntfo9IVg2Ca3F4=;
	b=rYGJBzXnhNHxs1Mq2QlD8Kucs1WThfRR5Uh5XVcIlJmoEA9koOQY8YXxTV7LAUPPC0pC
	 TQbsNJ4PIC56MJXjYMM3E/7C04HggR4QOgL/Smuqh/jpyXKJbMdmW3qLt7IMs227waUw1
	 CzsHnIBPa5UBGNrDe/Q9LzUOGgryaECtNieowNwYDSM06i/D3WgdEt0KEtMtAchucZAi2
	 xZGTbXiirwj8MIlQCJCSMZwyEeWVRz/qtLITowcMYES86X+6CAxptgD8DhgWybT1v9DrA
	 N7lHuD9nzdaxZAGG0WHN86DjIXJZoSM/ZRoFeZJ82ltSxdTdrKZ6GPmUhPhSSdtmGdA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798022731;
	bh=7gKUhsiWf3rkBh0WtY7aglpsVIqWUntfo9IVg2Ca3F4=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=XZCizpdTP9aDxVKNEbE4IjQfxpQHIY98vMOdHrW4g80/02H22hRarzYaBaVg/htwY
	 Qx5QIDERfxZLaLeGibiVoEJTrsRlJiuYjxLozggjvl+FM2J+bPJjUWI5dEYmhWZLjQ
	 5p2LZMlBjZUwNyFepcEEFbF4PYfFhxx4aVGH/+YvVKOoUc2QEpMBqw+d24qPDZn12X
	 JbK+Q8hHv71Q0+1je0kAIW+W51NnFVNh0hhsXe1l+1L3GgOeujG85mnYStau98yIZD
	 lZdd+X6wk/mlzGSjn8BbxIEVvsiyZ6xSvHCkNbsRBRKTU1O2573PXMeOGDCIWYQYTE
	 R19Y4GXXbBwgA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9D7BE40B2C;
	Wed, 23 Dec 2026 10:45:31 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 259032F5
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 10:45:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0A48960AC8
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 10:45:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Z1580hDNZuiw for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 10:45:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CECA5605DA
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c110::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c110::1;
 helo=bn1pr04cu002.outbound.protection.outlook.com;
 envelope-from=pranav.vinaytilak@amd.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b=IH6zuaC7
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c110::1])
 by smtp3.osuosl.org (Postfix) with ESMTPS id CECA5605DA
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 10:45:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7gKUhsiWf3rkBh0WtY7aglpsVIqWUntfo9IVg2Ca3F4=;
 b=IH6zuaC7JwKt0bx/t37f2ipkSxRp7PGkFcVEmC7+uin0U+2UcS9sQGpm/8nHqu0ukNwTEBCpo+9a16mufg+OllHOmMBu5e2ITpMu/ahw/vMb9qUlgEHS68xmJ+AjcQWVXkeSOxw/ZqXfvyOSKKrR+KiQgfT4zFUdyNrCmXrRubg=
Received: from FT1PR12MB180078.namprd12.prod.outlook.com
 (2603:10b6:170:1f::13) by DS4PR12MB9793.namprd12.prod.outlook.com
 (2603:10b6:8:2a3::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 10:45:23 +0000
Received: from FT1PR12MB180078.namprd12.prod.outlook.com
 ([fe80::9d1b:f942:c5de:6dd4]) by FT1PR12MB180078.namprd12.prod.outlook.com
 ([fe80::9d1b:f942:c5de:6dd4%3]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 10:45:23 +0000
From: "Vinay Tilak, Pranav" <Pranav.VinayTilak@amd.com>
To: Tom Rini <trini@konsulko.com>, Svyatoslav Ryhel <clamor95@gmail.com>
CC: David Lechner <dlechner@baylibre.com>, Randolph Sapp <rs@ti.com>, Carlo
 Caione <ccaione@baylibre.com>, Ilias Apalodimas
 <ilias.apalodimas@linaro.org>, "u-boot@lists.u-boot-project.org"
 <u-boot@lists.u-boot-project.org>, "Begari, Padmarao"
 <Padmarao.Begari@amd.com>
Subject: RE: [PATCH v1] boot: fdt: Handle already reserved memory in
 boot_fdt_handle_region()
Thread-Topic: [PATCH v1] boot: fdt: Handle already reserved memory in
 boot_fdt_handle_region()
Thread-Index: AQHdiuOIsj77f31wikql60cKtTtv7Ldja2KAgAb+SNA=
Date: Wed, 23 Dec 2026 10:45:23 +0000
Message-ID: <FT1PR12MB1800782F75EC31215BA58B3180FB27A@FT1PR12MB180078.namprd12.prod.outlook.com>
References: <20261213092209.113995-1-clamor95@gmail.com>
 <20261218223903.GA1650642@bill-the-cat>
In-Reply-To: <20261218223903.GA1650642@bill-the-cat>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_Enabled=True;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_SetDate=2026-12-23T09:43:49.0000000Z;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_Name=AMD Public
 v26; MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_ContentBits=3;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_Method=Privileged
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: FT1PR12MB180078:EE_|DS4PR12MB9793:EE_
x-ms-office365-filtering-correlation-id: ba01c086-b8e7-4cae-8ead-08df60e1d8ca
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|376014|1800799024|366016|18002099003|22082099003|261028144727099003|261026121527099003|10067099003|261026140227099003|261021123027099003|261022075727099003|38070700021|261022115727099003|261009223027099003|261022105027099003|261021121427099003|261102123227099003|56012099006|4143699003|11063799006|5023799004;
x-microsoft-antispam-message-info: WKhdsLs8e7q78UFi8Qttqc8h/pIXTCn0frwUy0PE25wAqIv7Lp5t5v9LR+6KpERMNrV4XQ+9nADkwSx7zSISigRGESOGRx/d5TAXiEkogBoWLiFZnXGh5haUjooaGqrIKXN0B3hv5CBKYg8SzaZmLdDUaoty7Bz78mDBwy72rOy566JhDH7B2ldUHWEG+ghXDlvQ1gR+JOwn3SxEeKNt7OLTLbFneAGT5PdqWzkA50dAkIbVw3suQ8YhfrmFMAbccMPkfqRzDkhnG5Q60SUqgMGQ9buKekWqBwoJvh8I/0fHC1ONBR4DM2+5JRKAvazIsC5+LGN1D8V2RG5wrnxjL2jFjaTGUCOOJ9wMjvEipAyYbl5s7+5W7F9AW1QftqNa/1Vh6izrA7Pblp78+JmNzaOwo0heVKtWLfV5djScRp5bPwVtYE6EYvL7sptEralYQDtupCr34k8EusdfJ2Tc5vi0L+4wBzh21jcqTBct1fiuPmxDi0E8+aLtFtTkrW3UO4KUSYbvONsAQv6VbOQ6iliF+2JLAcY6kWaCvPvXCTUEANDPWHT3afEQNa08OkdSJ0ZnSvzo1YEEbkoHQpguE99B4xr60kwxXze+hlFh/PnVNpP/sXYGfm8YTculs4ftDdWlpHURWHoisqLqlUlXrwLXUlCW+VBOFQaxZ+25FDo=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:FT1PR12MB180078.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(18002099003)(22082099003)(261028144727099003)(261026121527099003)(10067099003)(261026140227099003)(261021123027099003)(261022075727099003)(38070700021)(261022115727099003)(261009223027099003)(261022105027099003)(261021121427099003)(261102123227099003)(56012099006)(4143699003)(11063799006)(5023799004);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?u/G+cfLygxyJJ20chSFR204Xgp+JUdweLqtfKrUYlwLSaPeMKbJzgfTc3Axm?=
 =?us-ascii?Q?WNUCp/kVz+h+Am1Ja1QShOG9J/QTwOhG+0IkGsiTap58vZOqi9ZlLvqj8si6?=
 =?us-ascii?Q?oAGfbLN7P8g1md5e1eQabB6P09+fY/Ge3Y23z7Tr2VafGK0GMbhJn6SWSJ1k?=
 =?us-ascii?Q?J8xvQ2tt0qVGFtI2c0uI7/4i/dFmfx67TxszW5by29eDtsqVHRel22gP//p5?=
 =?us-ascii?Q?b14NYrzvIHmVYM0DAcy+2dLABVp3Sw+7JBU77AS6l9z6JpSDXmEsdvAcn1GE?=
 =?us-ascii?Q?NGhdXe1FD3Ud43IwOw+7U3aUeFC7q0XrrMrt4tTr6XPLLG6SUxRW+3iaZbfY?=
 =?us-ascii?Q?/c3kBu7nzuRmtRXklb0zXnY7njf/xRhM40/ZrWjrs+xWR6uILB5KfhLyyier?=
 =?us-ascii?Q?DMCIuxvs3BmyqjaL9+6YiogvUhZvSVv0QMaGSZdwOB7FbZfxGX1xKYHEy6GJ?=
 =?us-ascii?Q?06c0/7sMRgYtSQ8cpv3a0WdjJRlxy06Is99Si29hYq+VqDagvEl39or+NuRu?=
 =?us-ascii?Q?2a7IYQYk2/g63JMO0d2wFEIWdRgmIrHZYdECWXKRNIlYpFmv7oDBukXiJGBB?=
 =?us-ascii?Q?gAzaMyxh8RpUl/j2ZBVlRKi/z99yjFrjT6sPZNxDpTjEpaQ1cRpNBUUwnrE1?=
 =?us-ascii?Q?5lCLQplSyJjPlYohbF81Zbw5ZvL8rzkPZOeVy5CFn4chmI7PLUBrb0XJV1bV?=
 =?us-ascii?Q?78shhqGX6jZDBC8oA3AlNdD9rSfgnt8BbmcZUFEfcYY27dyLziN26+5eDlm8?=
 =?us-ascii?Q?0aK65+gUp7t/RVqatmoxrRY3KY2F4e7iIuHgE/0BlapmIxS0YQ78G1uhbmnX?=
 =?us-ascii?Q?Yb0I5dd76TXQXrhfHDBGq0HWBchcl5u4+pHHhl7kdD2DxJO0o+eKBCROoaj7?=
 =?us-ascii?Q?kt7FYdXBinA83CDaGni7wc9iWxYec1QQ5GU5bJsV31h9Ww8UJUPqZX2gW9di?=
 =?us-ascii?Q?ysheESZAo8sQXAfaGkIlbuGz63KXdzp3oDSinJXQpKGe6L4eBaSrzF25RnHW?=
 =?us-ascii?Q?DS1YjNDtVpoS5qEa2XDXhIz9GctJLGhnxfZDO6ToNT9aVMRXZT2ZVWsa/4JA?=
 =?us-ascii?Q?aIyhjoftwqyOSMDGK0HMe1byyXx2Edtu8x/BJ8USgODL0w1xlFSdki4DeYow?=
 =?us-ascii?Q?PhsYR1V9md2klMy+W9SdaWKHufBpVvvjQh9mNWsK1lyB1jK41K5s3xL9AWjS?=
 =?us-ascii?Q?qbxcin5qPJ9c+Xc0Y7zO3YfcBT6bgcRLHXkj/JofCb3g4172AgbCRKE9PFBb?=
 =?us-ascii?Q?U76lP6f3KZir70TeoNhRjlm8ireQyxiiQyfwl0EFLDhst0MbVkXz70Rwfhrj?=
 =?us-ascii?Q?Khdk9S4MXkfiC4uUCQby6DgrcYqPMV8L4FfqRqQuPbQOGikY7E9uO7SEARxd?=
 =?us-ascii?Q?wQFWuTx7ytmfwplyjLbN3TtT25x2ahp/eURJFHQnvt6sYj3L/X8dCamu9BXg?=
 =?us-ascii?Q?/tXfLTMtZfwx4jRK281Fdg6b1srTWuPVTE6SyXEmH4I/4JHfPrkwHqPIcigD?=
 =?us-ascii?Q?VALN+5a6VyBgOkaJQ5aoopJQABoUA6p4e65+tORR4TBXFELAF1GsC7QFQ9XU?=
 =?us-ascii?Q?aHpuXdTlgg/iZDj4+/FFVYum34GP9gEV5JUPypeTpZdvNGspuQ+rh811smhK?=
 =?us-ascii?Q?LcP+c3Fh0YhsP2UXQ/ooiAM9hfCSNyvpuJmEVjpwOz/9rCBKGhDRgBytWjgX?=
 =?us-ascii?Q?h6+yFnFmL7v1C9cGPf60JThwuuE9eMMWmZcHq26zgFkd07n0?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: FT1PR12MB180078.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ba01c086-b8e7-4cae-8ead-08df60e1d8ca
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 10:45:23.0399 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: FndMUWLj/NLth/7vRnd22YZMfJq9c7c2zSbcc5jf0Xsr+NlWclHm0XAye91xxxeVrjdLua5ZPs0P9581lQevIw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR12MB9793
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Public

Hi Tom,

> From: Tom Rini <trini@konsulko.com>
> Sent: Saturday, December 19, 2026 4:09 AM
> To: Svyatoslav Ryhel <clamor95@gmail.com>; Vinay Tilak, Pranav
> <Pranav.VinayTilak@amd.com>
> Cc: David Lechner <dlechner@baylibre.com>; Randolph Sapp <rs@ti.com>;
> Carlo Caione <ccaione@baylibre.com>; Ilias Apalodimas
> <ilias.apalodimas@linaro.org>; u-boot@lists.u-boot-project.org
> Subject: Re: [PATCH v1] boot: fdt: Handle already reserved memory in
> boot_fdt_handle_region()
>
> On Sun, Dec 13, 2026 at 11:22:09AM +0200, Svyatoslav Ryhel wrote:
>
> > This fixes the same issue described in commit 5a6aa7d59133 ("boot: fdt:
> > Handle already reserved memory in boot_fdt_reserve_region()"), with
> > the only difference being that boot_fdt_reserve_region() returns void
> > and therefore does not block the further boot process. However, error
> > messages still remain.
> >
> > Fixes: 623f6c5b6ab7 ("boot: image-fdt: free old dtb reservations")
> > Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> > ---
> >  boot/image-fdt.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/boot/image-fdt.c b/boot/image-fdt.c index
> > b2065404a55..439b658d8c5 100644
> > --- a/boot/image-fdt.c
> > +++ b/boot/image-fdt.c
> > @@ -112,7 +112,7 @@ static void boot_fdt_handle_region(u64 addr, u64
> size, u32 flags, bool free)
> >             ret =3D lmb_alloc_mem(LMB_MEM_ALLOC_ADDR, 0, &rsv_addr,
> size,
> >                                 flags);
> >
> > -   if (!ret || ret =3D=3D -EFAULT) {
> > +   if (!ret || ret =3D=3D -EFAULT || ret =3D=3D -EEXIST) {
> >             debug("   %s fdt memory region%s: addr=3D%llx size=3D%llx
> flags=3D%x ret=3D%ld\n",
> >                   free ? "free" : "reserve", ret ? " failed" : "",
> >                   (unsigned long long)addr, (unsigned long long)size, f=
lags,
> > ret);
>
> Pranav, does this also solve the problem you fixed with
> https://lore.kernel.org/r/20261207043253.254780-1-
> pranav.vinaytilak@amd.com/ ?

It does suppress the same error message but it does not prevent the duplica=
te reservation attempt.
The issue with ignoring -EEXIST is that lmb_reserve() also returns -EEXIST =
for partial overlaps and reservations with different flags. In such cases t=
he requested reservation fails without any warning.

Commit 623f6c5b6ab7 ("boot: image-fdt: free old dtb reservations") removed =
the earlier -EEXIST check to make such failures visible again:- https://lor=
e.kernel.org/u-boot/20260604155038.3182-2-rs@ti.com/

My patch [https://lore.kernel.org/u-boot/20261207043253.254780-1-pranav.vin=
aytilak@amd.com/] checks whether the requested range is already fully reser=
ved with the same flags before calling lmb_alloc_mem(). This avoids the dup=
licate reservation attempt while keeping the error messages for partial ove=
rlaps and flag mismatches.

> Or Svyatoslav, do you prefer that other patch instead? Thanks!
>
> --
> Tom

Thanks,
Pranav Tilak
