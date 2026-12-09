Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7D5A606A335
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 07:01:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=sr3MIdWj;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=oRFQmdbe
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 82822406CD;
	Wed,  9 Dec 2026 07:01:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id l3kMT3wmAF7F; Wed,  9 Dec 2026 07:01:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D8E45405AB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796799703;
	b=P2Ea6f65Yblu8YF0vggy6G7cql2mQHgqE3djODoK23hlAnchYp02rPAYeUsU85ZsdGpL
	 4iPcJ7dcn4Op5lOTmblr0SpZpP0WXYUsX6PpJA7gPc3I2edkzmfcT+10JOfmDITp+GCnF
	 ZpqQ9oErA24qtpbb56mzIHM6RQt6Kx6GKNyrHNPO1Gtiieyop1fAtEhDr8PRVU2Ze8zNe
	 BUFg0vooNguMozNw0a0C/7PeoL7MX4z9fLH7nNWzIac8yJpCooyZBCSaSlmk4N+5/HItp
	 HILVlqGOuHxQbU4nJeWxbPeCigqKBQ6FhH1NDHYYHxpjAA7N2I25D4x4URBDOiJHI0w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796799703;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-atpmessageproperties:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:MIME-Version:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Virus-Scanned:
	 X-Virus-Status:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=+Gr5a6LlVlPyAAO29U7J3aFfwKxn8/LUNCE5ykK2Ng4=;
	b=MJxx5YyfCiVhDy9ZaNItjXxv1sdSqj8+5HI8Jrei981yINia6eY+8wRvFkHhTOS3gdAz
	 g3UdR4YotzpuwoZ8xMg5mDgf8lzpIj1E8BAjbXimqcCephFNApAL/sH+VjEflJFZebetX
	 inY7wkZBb1Wvy23+uaWAEnwQR46BZLuYpQZufI7XPa9l8dLUJ8rbDbIMg92EWf35Jwlae
	 1z94s2ZkNBo5Ha2SJYS1sYULVElolZQkMEOyXE38ZnuvFpFu7LAPQkJDaZqkUzgBo8EEy
	 vHnSq2ve40c22bIS0WOjOo6PJWhq8Dfbfkc8uTYvEB56iSmHe8oBLWKlzZ3guA3YoCw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796799703;
	bh=+Gr5a6LlVlPyAAO29U7J3aFfwKxn8/LUNCE5ykK2Ng4=;
	h=From:To:CC:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=sr3MIdWjaa0+P8Gmwk1X9GgZaW/RMzuhFzHYro1axrbmU8HUu9oyB9gPI/e9Jsx0k
	 iJ+N2nEivPY7RVC2CxbKwmkoFASBHPIU/tO7kC2fN9WzaCAct2GGSZtBAh95yoXnoS
	 hMeywOJlImIdCLiRz2BD1dTF4Re8WL2iKMOqdCR7a6RkWHqV5b3jUKwtQx658iZ31s
	 H7tvKJ+UEZTCN33LJUjh8JecPPiSsLEUjyHXITVOScgRQol2fF50YtXQtjMCmI5TUs
	 31uyv+N+H2w1qUVq250ARygr7H2OqvP9cw9i6ZdIqFL7ILAYn9OGZpNxuZ/XlggtYv
	 TL18voOiHNg5A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D8E45405AB;
	Wed,  9 Dec 2026 07:01:42 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1797995F
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 07:01:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id F0FD480CFE
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 07:01:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2xPUqdC4iz7E for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 07:01:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 30EDB80C81
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:238:438b:c500:173d:9f52:ddab:ee01"
X-Comment: SPF check N/A for local connections -
 client-ip=2a01:238:438b:c500:173d:9f52:ddab:ee01; helo=phobos.denx.de;
 envelope-from=tien.fong.chee@altera.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp1.osuosl.org; spf=fail smtp.mailfrom=altera.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256
 header.s=selector2 header.b=oRFQmdbe
Received: from phobos.denx.de (phobos.denx.de
 [IPv6:2a01:238:438b:c500:173d:9f52:ddab:ee01])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 30EDB80C81
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 07:01:34 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id C7E1C847D6; Wed,  9 Dec 2026 08:01:30 +0100 (CET)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazlp170120001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c10d::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id A202283108
 for <u-boot@lists.denx.de>; Wed,  9 Dec 2026 08:01:22 +0100 (CET)
Authentication-Results: phobos.denx.de;
 dmarc=fail (p=reject dis=none) header.from=altera.com
Authentication-Results: phobos.denx.de;
 spf=pass smtp.mailfrom=tien.fong.chee@altera.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+Gr5a6LlVlPyAAO29U7J3aFfwKxn8/LUNCE5ykK2Ng4=;
 b=oRFQmdbeCK7NNfM+PzJyoGf62T9Wpv6u7gknoDZGlJlzITYSXH985l/dCzeB0OPdcv7CHGKXHG/PHvzBOlgGpS5GqxOql/mHFrmD/R1SViIFb29dZexckP9WKPhEFJTG8w+NRL/t7nYVqjgP7JMsOLtNV038kFoSir91/Ov0fBO6jTXyORaQ8E+M0PGXYOh3vnC6qUsl+shusz3TJtlutSwCYVsLJ14tob0NgwnM+Jehu8cvt5VukDDPthOPllXOeWKzhQDQ9R7YywCsd1Uiu6HX4B4J32u9Fs0RWd5b+fsuyOnLRGWg8VLD7TUUeqh8fu5WBajuvkcYV/eQcshxrQ==
Received: from CHBPR03MB959535.namprd03.prod.outlook.com
 (2603:10b6:610:40d::14) by LV3PR03MB7432.namprd03.prod.outlook.com
 (2603:10b6:408:1a5::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 07:01:12 +0000
Received: from CHBPR03MB959535.namprd03.prod.outlook.com
 ([fe80::26cf:5066:9d0f:c79d]) by CHBPR03MB959535.namprd03.prod.outlook.com
 ([fe80::26cf:5066:9d0f:c79d%4]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 07:01:11 +0000
From: Tien Fong Chee <tien.fong.chee@altera.com>
To: Tom Rini <trini@konsulko.com>
CC: U-boot Openlist <u-boot@lists.denx.de>, Alif Zakuan Yuslaimi
 <alif.zakuan.yuslaimi@altera.com>, Boon Khai Ng <boon.khai.ng@altera.com>,
 Chen Huei Lok <chen.huei.lok@altera.com>, Mahmoud Komaiha
 <mkomaiha@umich.edu>, Kok Kiang Hea <kok.kiang.hea@altera.com>
Subject: Pull request: SoCFPGA changes for u-boot-socfpga-next-20261208
Thread-Topic: Pull request: SoCFPGA changes for u-boot-socfpga-next-20261208
Thread-Index: AQHdh6jsa4ksavs8wkq7SsAYv4I31g==
Date: Wed, 9 Dec 2026 07:01:11 +0000
Message-ID: <CHBPR03MB9595353948CC41A4239754172EA7552@CHBPR03MB959535.namprd03.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_43f0520e-0011-44d3-b6f7-0e705cf4078b_Enabled=True;
 MSIP_Label_43f0520e-0011-44d3-b6f7-0e705cf4078b_SiteId=fbd72e03-d4a5-4110-adce-614d51f2077a;
 MSIP_Label_43f0520e-0011-44d3-b6f7-0e705cf4078b_SetDate=2026-12-09T07:01:10.754Z;
 MSIP_Label_43f0520e-0011-44d3-b6f7-0e705cf4078b_Name=Confidential;
 MSIP_Label_43f0520e-0011-44d3-b6f7-0e705cf4078b_ContentBits=1;
 MSIP_Label_43f0520e-0011-44d3-b6f7-0e705cf4078b_Method=Standard; 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CHBPR03MB959535:EE_|LV3PR03MB7432:EE_
x-ms-office365-filtering-correlation-id: e0431ffe-5dab-4625-f655-08df55c2355e
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|31052699007|39142699007|1800799024|376014|11063799006|56012099006|18002099003|6133799003|3023799007|8096899003|55112099003|10067099003|261022105027099003|261022075727099003|261028144727099003|261026140227099003|261026121527099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|261009221227099003|38070700021;
x-microsoft-antispam-message-info: ody38U5Y1Fe1J2aQQMYjdKAAlBSIrzMRS5X0iQ5NUqLYeTKVE4Ty9wp/vy/DouKQ++teWolOeHIxbXnR1XxyCptOcToaVMUH3Yv4lPH36VvscgKe1SZxGekBAK2NED31DLF0MWhNaxuKztbJvYiG9t0HCYiPld+ZteS5r5wVnMZctbAOyfd8SLCesf7VA5auX+u8qTcAIfXfHGVXlZumRUGiN8A2mrIEZqPU2PqnwZR+aGo1Qw0ry9rzwMR9bqpjZet9YQ5SY+bimEeNKi4jk0ow66+mlNhutbtx3wPQvqiA5jZGbr8p2Q85Ti3KDuaqVTpBhd8unHVHkOxs7cfAtIZPWCaJPSNq9VgVTo0KGdts/2MvugbwgpL5z4TRSfURbaDJp5Jz+pIXukk1jV6/lXxUPCsJQsf56WUKPhwolE/3cG+DZBrLTybt9PPRueVLdkKrHK6yQDYiBCWmi1Qi0xN0xKIjO2tZwu84Pg6Xrsf5j4rY6CvhRI9C2FkiBBWhIWyNL9uVCxAnU4djaoy1htHCOfdPhmoNq0SiNvPsNXCjGsWbNn0RQGXYlYCyrEK+5fnkknq/3mOiUzLXil53wlYpOChLpYaAzMrt17lvyS8094idNf4NwzLKlp5yHjFlFvINNRh2syATIsS4osjLQm4omEWCYEu5owCIZp9DPj4=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CHBPR03MB959535.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(31052699007)(39142699007)(1800799024)(376014)(11063799006)(56012099006)(18002099003)(6133799003)(3023799007)(8096899003)(55112099003)(10067099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(261009221227099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?7mRK0ZJ2126NPiR232FuQBBDLJRjLcvC1pylrVrO8tJjnrrkWGl4a2rzTt?=
 =?iso-8859-1?Q?YcE8H5IcecLZGcX/E+koMtBia2lkOteX6Va6kEpUXZnDMA3FcjDMf3LX7Q?=
 =?iso-8859-1?Q?9LoF8llKOx2mhsBsP6Bkf8QyAUzx/9WryL/+pKGZ3nMfpqx1D1ncRQQT4r?=
 =?iso-8859-1?Q?e6pjg3I8UwxbTAQ02cEdE2COse5Mqmx6nebd/lL3E3R1oKdLe58edq0+Zl?=
 =?iso-8859-1?Q?l/bn04QmIePqvsfiry7kEyhfB9NnjcPOeYF4jvWD87fB6svvxbk+Fct1zk?=
 =?iso-8859-1?Q?uvGcCSig8QXdJ/foD7STkmrVXKjFZv37k15fkpXz8+eOQhoCG6pByIosyQ?=
 =?iso-8859-1?Q?mS/10GN5axsdLujLhF+jtmuOHnq07BWcFGwQA+IwVkdlCmoNbAiOoUc7B8?=
 =?iso-8859-1?Q?NxzBNCWUGtBO0jWOSeonxH6WDQeSWtt8B3sTx3DQqfygJV90L0hmdzbZ8H?=
 =?iso-8859-1?Q?VJcuL/BHU5KXcWE7dDLXMEpQVvVLNBhRZStQ9f60jvI0xR98fDFN9+bK+x?=
 =?iso-8859-1?Q?R5XsmUFwT+83UfxaDMVggTrXYJSSt7t7Q0kJYT1TGXpGEoLfzKGPTwksqS?=
 =?iso-8859-1?Q?G5k2m3Rnz4lrmxKlF1hRalAT5l9zYJul8lSk7owgxu9mz4LmpV+Ar7XiHW?=
 =?iso-8859-1?Q?HufBn6qMN7OY8R3MdxHCXl5UBCMEjlQ/9b65eo81umAAAS/n7Vtaf212Dl?=
 =?iso-8859-1?Q?e51ppKdMrh9uOlPsXOg46gVJgJhlybdeuolc4lfXSFdO3PeBdkWM8A1V1D?=
 =?iso-8859-1?Q?5b/zWi3pHQC8Q6+vjTMeBcNPgJPo1aXHvwVGvf8fH8HVXuFlCJx4FU9y+Y?=
 =?iso-8859-1?Q?qto64Gkbk6gedhH4sDBvL1+K1sIhbhvQrB1PbpIXs/kxnbBrE2p+TInKXq?=
 =?iso-8859-1?Q?buTdmKeRDNNFbaSm5SnEWn5EA92PyhKRZfwqVS9Bpor4ZjcrBQrj4zPg0Q?=
 =?iso-8859-1?Q?4xd2btYw1isiDj+u/5KM76KGhLnoHmtUFZrpliWzsh88/Igd1p2RoNkjyC?=
 =?iso-8859-1?Q?m/0iAcQ9+Pky/ucpFGkbiraBi4VWorhKidgrx8CajyKqFJPZWmgQvQ3P0m?=
 =?iso-8859-1?Q?Fd2VrKGlI8QB4GyT5ptx0Y5Au6/99f7a75SXWvnQPbS9Z2SWCUFDF+G+oD?=
 =?iso-8859-1?Q?4CJojhiaJbFjASekdekJFfV0J9H9xhQXsQHxfBFz4ZRAdOm6qfgtElFxEo?=
 =?iso-8859-1?Q?KwoEbDpJfIT9lqyPt1DTUBof5GFE8BuUl1vquBpctG8ZkguU+A/RF3Sdze?=
 =?iso-8859-1?Q?OyJvnJzT5pjsJzHBKgjVarY1BkAaKiNAMWB31KSM/snZk/C22T8TjBsQNP?=
 =?iso-8859-1?Q?ClrNUdrbiH7VXNjDsLV7FOCjnhARhPn+vW3ymmlNazNiAq0hapdyJdS4q7?=
 =?iso-8859-1?Q?ebyx8NnVjJeuYnrnKoxHk1sUz13ZbVcpGbhjBT+8zO63Sxgd8OGftv5GmV?=
 =?iso-8859-1?Q?o5em9zWnW9oFxGo82qjldLM9fn8R1cw4m2ClHcK7FmgMySxW6QafI57RsC?=
 =?iso-8859-1?Q?4sQTD/59XRci/IRY7UGynNCfsSUTrD1uSdiH/CldUCrcg6VjB1kzE3Zr0o?=
 =?iso-8859-1?Q?xQr5xsoHJzVEP3jLzi/t9QFHPeWbMHUsC4sbugcZd6n1I/5JYo25xVKL6j?=
 =?iso-8859-1?Q?Hs0R5Plu6prwuA6r+L+2jFtqbM+KRFueq8BrQpg6jFYBcobkbFisZibh6M?=
 =?iso-8859-1?Q?1t1AmljxySX8fwUbLNZY1MDsGcJQSJ4Wy9nl7JXAOkXT0luxIFt9vdrXdC?=
 =?iso-8859-1?Q?Q3wxO8X+deE3QoUYEjLIemI0HJXcDn4MsmR6YBZNTewVX8tfKI7fs+yuTF?=
 =?iso-8859-1?Q?mkRCA/jeRA=3D=3D?=
Content-Type: multipart/alternative;
 boundary="_000_CHBPR03MB9595353948CC41A4239754172EA7552CHBPR03MB959535_"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CHBPR03MB959535.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e0431ffe-5dab-4625-f655-08df55c2355e
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 07:01:11.6744 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: nch13WbDmAeBhAFsjv5IFixZRDTWbBhpk8ZldS9/cbU08mFJ5AMtnIf9s0ESUhnnVV5mRwHVnW2HrDbEDapInnCRYU1ta5CcP6duEsy6Glc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR03MB7432
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_FAIL,SPF_HELO_NONE autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--_000_CHBPR03MB9595353948CC41A4239754172EA7552CHBPR03MB959535_
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable


Hi Tom,
Please pull the following SoCFPGA updates for next.
This pull request contains DDR retention and recovery improvements for N5X,
new Agilex3 and Agilex5 board support, storage and device-tree updates, and
SoCFPGA maintenance fixes.
N5X DDR retention and recovery
* Replay the PIE handoff when restoring DDR retention state.
* Reconfigure DDR when the memory-clock handoff changes.
* Add DDR4 self-refresh support and retention calibration backup nodes.
* Re-initialize DDR after watchdog recovery, initialization hangs, and
double-bit ECC detection.
* Add DDR initialization progress tracking and required retention configs.
* Improve controller validation, reset-status handling, diagnostics, and
mailbox readiness.
Agilex and board support
* Add Agilex3 SoCFPGA support.
* Add Agilex5 MDK external GPIO expander support.
* Add Terasic DE-25 Nano board support.
* Enforce MMC FIFO mode for high-memory access.
* Skip the HPS SMMU secure configuration when the device-tree node is absen=
t.
* Update Agilex7M SPL data save and restore implementation.
Boot, storage, and device tree
* Add QSPI raw-offset loading support to fs_loader.
* Enable the N5X QSPI mailbox before DDR initialization.
* Add NAND SPL configuration support and allow the required NAND block size=
.
* Add Cyclone 5 QSPI support and distro-boot environment variables.
* Add the legacy peripheral-reset compatibility Kconfig.
Clock and cleanup
* Correct N5X EMAC clock-source selection and document PLL bypass behavior.
* Update system-manager device-tree register masks and security-control
register size.
* Disable the Stratix10 mkeficapsule tool build where it is not applicable.
* Fix the dead MMC boot-sector guard and related SoCFPGA cleanup.

Best regards,
Tien Fong


The following changes since commit ddb50d58ee013903c11cb9a8f066cfe0b845b842=
:

  Prepare v2027.01-rc4 (2026-12-07 17:51:58 -0600)

are available in the Git repository at:

  https://git.u-boot-project.org/u-boot/custodians/u-boot-socfpga.git tags/=
u-boot-socfpga-next-20261208

for you to fetch changes up to 0586e0a3b8b1d0fcf9d53a2d672fad4b00e460c7:

  configs: socfpga: Add QSPI support for Cyclone 5 (2026-12-09 08:35:26 +08=
00)

----------------------------------------------------------------
Alif Zakuan Yuslaimi (6):
      arch: arm: dts: socfpga: Update L4_SYS Security Control Register size
      arch: arm: dts: socfpga: Update system manager core registers masking=
 bits
      arm: socfpga: Update Agilex7M SPL data save and restore implementatio=
n
      arm: socfpga: agilex3: Add Agilex3 SoCFPGA support
      arm: dts: socfpga: Add Terasic DE-25 Nano Board Support
      arm: dts: socfpga: Add Agilex5 MDK external GPIO expander support

Boon Khai Ng (3):
      configs: socfpga: stratix10: Disable mkeficapsule tool build
      include: configs: socfpga: Add environment variables for distro boot
      configs: socfpga: Add QSPI support for Cyclone 5

Chen Huei Lok (12):
      drivers: clk: n5x: Fix incorrect EMAC clock source selection
      drivers: clk: n5x: Use FIELD_GET for EMAC clock source selection
      arm: dts: socfpga: n5x: add DDR retention calibration backup nodes
      arm: socfpga: n5x: enable QSPI mailbox before DDR init
      configs: socfpga: n5x: enable required configs for DDR retention
      ddr: altera: n5x: rename is_ddr_init_skipped() and quieten reset log
      ddr: altera: n5x: drop always-false unsigned less-than-zero checks
      ddr: altera: n5x: reconfigure DDR when mem-clk handoff changes
      ddr: altera: n5x: Replay PIE handoff on DDR retention restore
      ddr: altera: iossm: wait for mailbox ready before commands
      arm: socfpga: spl: skip HPS SMMU secure config when node absent
      reset: socfpga: add legacy peripheral reset compatibility Kconfig

Dinesh Maniyam (3):
      mtd: rawnand: denali: add NAND_DENALI_SKIP_BBTSCAN_SPL Kconfig
      mtd: rawnand: allow SYS_NAND_BLOCK_SIZE when SPL_NAND_CADENCE is set
      arm: dts: socfpga: enforce MMC fifo-mode for high-memory access

Jit Loon Lim (1):
      drivers: clk: n5x: update comment to describe PLL bypass

Mahmoud Komaiha (1):
      arm: socfpga: fix dead guard on board_spl_mmc_get_uboot_raw_sector()

Tien Fong Chee (8):
      misc: fs_loader: Add QSPI RAW offset loading support
      ddr: altera: n5x: Add self-refresh support in DDR4
      ddr: altera: n5x: set DDR init progress bit for watchdog recovery
      ddr: altera: n5x: re-init DDR when double-bit ECC error is detected
      ddr: altera: n5x: re-init DDR after watchdog reset from init hang
      ddr: altera: n5x: return error on invalid DDR controller type
      ddr: altera: n5x: use correct cast for reset status register read
      ddr: altera: n5x: fix debug log typo

 MAINTAINERS                                        |    1 +
 arch/arm/Kconfig                                   |    1 +
 arch/arm/dts/Makefile                              |    3 +
 arch/arm/dts/socfpga-common-u-boot.dtsi            |    4 +
 arch/arm/dts/socfpga_agilex-u-boot.dtsi            |    1 +
 arch/arm/dts/socfpga_agilex3_socdk-u-boot.dtsi     |  185 ++++
 arch/arm/dts/socfpga_agilex3_socdk.dts             |  222 ++++
 arch/arm/dts/socfpga_agilex5_de25_nano-u-boot.dtsi |  158 +++
 arch/arm/dts/socfpga_agilex5_de25_nano.dts         |  175 ++++
 .../dts/socfpga_agilex5_socdk_modular-u-boot.dtsi  |  151 +++
 arch/arm/dts/socfpga_agilex5_socdk_modular.dts     |   82 ++
 arch/arm/dts/socfpga_arria10-u-boot.dtsi           |    4 +
 arch/arm/dts/socfpga_arria10_chameleonv3.dtsi      |    1 +
 arch/arm/dts/socfpga_arria10_mercury_aa1.dtsi      |    1 +
 arch/arm/dts/socfpga_n5x-u-boot.dtsi               |    1 +
 arch/arm/dts/socfpga_n5x_socdk-u-boot.dtsi         |   13 +
 arch/arm/dts/socfpga_soc64_u-boot.dtsi             |   18 +-
 arch/arm/mach-socfpga/Kconfig                      |   23 +
 arch/arm/mach-socfpga/board.c                      |    4 +-
 arch/arm/mach-socfpga/include/mach/handoff_soc64.h |    1 +
 arch/arm/mach-socfpga/include/mach/system_manager_soc64.h |    3 +-
 arch/arm/mach-socfpga/spl_agilex7m.c               |   16 +-
 arch/arm/mach-socfpga/spl_n5x.c                    |    7 +-
 arch/arm/mach-socfpga/spl_soc64.c                  |   11 +-
 arch/arm/mach-socfpga/wrap_handoff_soc64.c         |    7 +-
 board/keymile/secu1/socfpga_secu.env               |    1 -
 configs/socfpga_agilex3_defconfig                  |   10 +
 configs/socfpga_agilex5_de25_nano_defconfig        |    7 +
 configs/socfpga_agilex5_modular_defconfig          |    7 +
 configs/socfpga_n5x_defconfig                      |    4 +
 configs/socfpga_stratix10_defconfig                |    1 +
 doc/device-tree-bindings/misc/fs_loader.txt        |    8 +
 doc/device-tree-bindings/ram/intel,sdr-ctl-n5x.txt |   44 +
 drivers/clk/altera/clk-mem-n5x.c                   |    7 +-
 drivers/clk/altera/clk-n5x.c                       |   17 +-
 drivers/ddr/altera/Kconfig                         |   11 +
 drivers/ddr/altera/iossm_mailbox.c                 |   49 +
 drivers/ddr/altera/sdram_n5x.c                     | 1079 ++++++++++++++++=
+---
 drivers/misc/fs_loader.c                           |   99 +-
 drivers/mtd/nand/raw/Kconfig                       |   14 +-
 drivers/mtd/nand/raw/denali.c                      |    4 +
 drivers/reset/Kconfig                              |   12 +
 drivers/reset/reset-socfpga.c                      |   30 +-
 include/configs/socfpga_agilex3_socdk.h            |   33 +
 include/configs/socfpga_common.h                   |   19 +-
 include/configs/socfpga_cyclone5_socdk.h           |   18 +
 include/configs/socfpga_dbm_soc1.h                 |    3 +-
 include/configs/socfpga_mcvevk.h                   |    1 -
 include/configs/socfpga_soc64_common.h             |    6 +-
 include/configs/socfpga_vining_fpga.h              |    3 +-
 include/fs_loader.h                                |   33 +

51 files changed, 2405 insertions(+), 208 deletions(-)

 create mode 100644 arch/arm/dts/socfpga_agilex3_socdk-u-boot.dtsi
 create mode 100644 arch/arm/dts/socfpga_agilex3_socdk.dts
 create mode 100644 arch/arm/dts/socfpga_agilex5_de25_nano-u-boot.dtsi
 create mode 100644 arch/arm/dts/socfpga_agilex5_de25_nano.dts
 create mode 100644 arch/arm/dts/socfpga_agilex5_socdk_modular-u-boot.dtsi
 create mode 100644 arch/arm/dts/socfpga_agilex5_socdk_modular.dts
 create mode 100644 configs/socfpga_agilex3_defconfig
 create mode 100644 configs/socfpga_agilex5_de25_nano_defconfig
 create mode 100644 configs/socfpga_agilex5_modular_defconfig
 create mode 100644 doc/device-tree-bindings/ram/intel,sdr-ctl-n5x.txt
 create mode 100644 include/configs/socfpga_agilex3_socdk.h


Altera Confidential

--_000_CHBPR03MB9595353948CC41A4239754172EA7552CHBPR03MB959535_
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
<br>
</div>
<div class=3D"elementToProof" style=3D"min-height: 18px;">
<div class=3D"elementToProof" style=3D"text-align: left; text-indent: 0px; =
font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helve=
tica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
Hi Tom,</div>
</div>
<div class=3D"elementToProof" style=3D"min-height: 18px;"></div>
<div class=3D"elementToProof" style=3D"min-height: 18px;">
<div class=3D"elementToProof" style=3D"text-align: left; text-indent: 0px; =
font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helve=
tica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
Please pull the following SoCFPGA updates for next.</div>
</div>
<div class=3D"elementToProof" style=3D"min-height: 18px;"></div>
<div class=3D"elementToProof" style=3D"min-height: 18px;">
<div class=3D"elementToProof" style=3D"text-align: left; text-indent: 0px; =
font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helve=
tica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
This pull request contains DDR retention and recovery improvements for N5X,=
</div>
</div>
<div class=3D"elementToProof" style=3D"min-height: 18px;">
<div class=3D"elementToProof" style=3D"text-align: left; text-indent: 0px; =
font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helve=
tica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
new Agilex3 and Agilex5 board support, storage and device-tree updates, and=
</div>
</div>
<div class=3D"elementToProof" style=3D"min-height: 18px;">
<div class=3D"elementToProof" style=3D"text-align: left; text-indent: 0px; =
font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helve=
tica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
SoCFPGA maintenance fixes.</div>
</div>
<div class=3D"elementToProof" style=3D"min-height: 18px;"></div>
<div class=3D"elementToProof" style=3D"min-height: 18px;">
<div class=3D"elementToProof" style=3D"text-align: left; text-indent: 0px; =
font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helve=
tica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
N5X DDR retention and recovery</div>
</div>
<div class=3D"elementToProof" style=3D"min-height: 18px;"></div>
<div class=3D"elementToProof" style=3D"min-height: 18px;">
<div class=3D"elementToProof" style=3D"text-align: left; text-indent: 0px; =
font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helve=
tica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
* Replay the PIE handoff when restoring DDR retention state.</div>
</div>
<div class=3D"elementToProof" style=3D"min-height: 18px;">
<div class=3D"elementToProof" style=3D"text-align: left; text-indent: 0px; =
font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helve=
tica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
* Reconfigure DDR when the memory-clock handoff changes.</div>
</div>
<div class=3D"elementToProof" style=3D"min-height: 18px;">
<div class=3D"elementToProof" style=3D"text-align: left; text-indent: 0px; =
font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helve=
tica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
* Add DDR4 self-refresh support and retention calibration backup nodes.</di=
v>
</div>
<div class=3D"elementToProof" style=3D"min-height: 18px;">
<div class=3D"elementToProof" style=3D"text-align: left; text-indent: 0px; =
font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helve=
tica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
* Re-initialize DDR after watchdog recovery, initialization hangs, and</div=
>
</div>
<div class=3D"elementToProof" style=3D"min-height: 18px;">
<div class=3D"elementToProof" style=3D"text-align: left; text-indent: 0px; =
font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helve=
tica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
double-bit ECC detection.</div>
</div>
<div class=3D"elementToProof" style=3D"min-height: 18px;">
<div class=3D"elementToProof" style=3D"text-align: left; text-indent: 0px; =
font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helve=
tica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
* Add DDR initialization progress tracking and required retention configs.<=
/div>
</div>
<div class=3D"elementToProof" style=3D"min-height: 18px;">
<div class=3D"elementToProof" style=3D"text-align: left; text-indent: 0px; =
font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helve=
tica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
* Improve controller validation, reset-status handling, diagnostics, and</d=
iv>
</div>
<div class=3D"elementToProof" style=3D"min-height: 18px;">
<div class=3D"elementToProof" style=3D"text-align: left; text-indent: 0px; =
font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helve=
tica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
mailbox readiness.</div>
</div>
<div class=3D"elementToProof" style=3D"min-height: 18px;"></div>
<div class=3D"elementToProof" style=3D"min-height: 18px;">
<div class=3D"elementToProof" style=3D"text-align: left; text-indent: 0px; =
font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helve=
tica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
Agilex and board support</div>
</div>
<div class=3D"elementToProof" style=3D"min-height: 18px;"></div>
<div class=3D"elementToProof" style=3D"min-height: 18px;">
<div class=3D"elementToProof" style=3D"text-align: left; text-indent: 0px; =
font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helve=
tica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
* Add Agilex3 SoCFPGA support.</div>
</div>
<div class=3D"elementToProof" style=3D"min-height: 18px;">
<div class=3D"elementToProof" style=3D"text-align: left; text-indent: 0px; =
font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helve=
tica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
* Add Agilex5 MDK external GPIO expander support.</div>
</div>
<div class=3D"elementToProof" style=3D"min-height: 18px;">
<div class=3D"elementToProof" style=3D"text-align: left; text-indent: 0px; =
font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helve=
tica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
* Add Terasic DE-25 Nano board support.</div>
</div>
<div class=3D"elementToProof" style=3D"min-height: 18px;">
<div class=3D"elementToProof" style=3D"text-align: left; text-indent: 0px; =
font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helve=
tica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
* Enforce MMC FIFO mode for high-memory access.</div>
</div>
<div class=3D"elementToProof" style=3D"min-height: 18px;">
<div class=3D"elementToProof" style=3D"text-align: left; text-indent: 0px; =
font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helve=
tica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
* Skip the HPS SMMU secure configuration when the device-tree node is absen=
t.</div>
</div>
<div class=3D"elementToProof" style=3D"min-height: 18px;">
<div class=3D"elementToProof" style=3D"text-align: left; text-indent: 0px; =
font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helve=
tica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
* Update Agilex7M SPL data save and restore implementation.</div>
</div>
<div class=3D"elementToProof" style=3D"min-height: 18px;"></div>
<div class=3D"elementToProof" style=3D"min-height: 18px;">
<div class=3D"elementToProof" style=3D"text-align: left; text-indent: 0px; =
font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helve=
tica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
Boot, storage, and device tree</div>
</div>
<div class=3D"elementToProof" style=3D"min-height: 18px;"></div>
<div class=3D"elementToProof" style=3D"min-height: 18px;">
<div class=3D"elementToProof" style=3D"text-align: left; text-indent: 0px; =
font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helve=
tica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
* Add QSPI raw-offset loading support to fs_loader.</div>
</div>
<div class=3D"elementToProof" style=3D"min-height: 18px;">
<div class=3D"elementToProof" style=3D"text-align: left; text-indent: 0px; =
font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helve=
tica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
* Enable the N5X QSPI mailbox before DDR initialization.</div>
</div>
<div class=3D"elementToProof" style=3D"min-height: 18px;">
<div class=3D"elementToProof" style=3D"text-align: left; text-indent: 0px; =
font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helve=
tica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
* Add NAND SPL configuration support and allow the required NAND block size=
.</div>
</div>
<div class=3D"elementToProof" style=3D"min-height: 18px;">
<div class=3D"elementToProof" style=3D"text-align: left; text-indent: 0px; =
font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helve=
tica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
* Add Cyclone 5 QSPI support and distro-boot environment variables.</div>
</div>
<div class=3D"elementToProof" style=3D"min-height: 18px;">
<div class=3D"elementToProof" style=3D"text-align: left; text-indent: 0px; =
font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helve=
tica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
* Add the legacy peripheral-reset compatibility Kconfig.</div>
</div>
<div class=3D"elementToProof" style=3D"min-height: 18px;"></div>
<div class=3D"elementToProof" style=3D"min-height: 18px;">
<div class=3D"elementToProof" style=3D"text-align: left; text-indent: 0px; =
font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helve=
tica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
Clock and cleanup</div>
</div>
<div class=3D"elementToProof" style=3D"min-height: 18px;"></div>
<div class=3D"elementToProof" style=3D"min-height: 18px;">
<div class=3D"elementToProof" style=3D"text-align: left; text-indent: 0px; =
font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helve=
tica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
* Correct N5X EMAC clock-source selection and document PLL bypass behavior.=
</div>
</div>
<div class=3D"elementToProof" style=3D"min-height: 18px;">
<div class=3D"elementToProof" style=3D"text-align: left; text-indent: 0px; =
font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helve=
tica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
* Update system-manager device-tree register masks and security-control</di=
v>
</div>
<div class=3D"elementToProof" style=3D"min-height: 18px;">
<div class=3D"elementToProof" style=3D"text-align: left; text-indent: 0px; =
font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helve=
tica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
register size.</div>
</div>
<div class=3D"elementToProof" style=3D"min-height: 18px;">
<div class=3D"elementToProof" style=3D"text-align: left; text-indent: 0px; =
font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helve=
tica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
* Disable the Stratix10 mkeficapsule tool build where it is not applicable.=
</div>
</div>
<div class=3D"elementToProof" style=3D"min-height: 18px;">
<div class=3D"elementToProof" style=3D"text-align: left; text-indent: 0px; =
font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helve=
tica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
* Fix the dead MMC boot-sector guard and related SoCFPGA cleanup.</div>
<div class=3D"elementToProof" style=3D"text-align: left; text-indent: 0px; =
font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helve=
tica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"text-align: left; text-indent: 0px; =
font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helve=
tica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
Best regards,</div>
<div class=3D"elementToProof" style=3D"text-align: left; text-indent: 0px; =
font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helve=
tica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
Tien Fong</div>
<div class=3D"elementToProof" style=3D"text-align: left; text-indent: 0px; =
font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helve=
tica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"text-align: left; text-indent: 0px; =
font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helve=
tica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"text-align: left; text-indent: 0px; =
font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helve=
tica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
The following changes since commit ddb50d58ee013903c11cb9a8f066cfe0b845b842=
:</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp; Prepare v2027.01-rc4 (2026-12-07 17:51:58 -0600)</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
are available in the Git repository at:</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp; https://git.u-boot-project.org/u-boot/custodians/u-boot-socfpga.git =
tags/u-boot-socfpga-next-20261208</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
for you to fetch changes up to 0586e0a3b8b1d0fcf9d53a2d672fad4b00e460c7:</d=
iv>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp; configs: socfpga: Add QSPI support for Cyclone 5 (2026-12-09 08:35:2=
6 +0800)</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
----------------------------------------------------------------</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
Alif Zakuan Yuslaimi (6):</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp; &nbsp; &nbsp; arch: arm: dts: socfpga: Update L4_SYS Security Contro=
l Register size</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp; &nbsp; &nbsp; arch: arm: dts: socfpga: Update system manager core re=
gisters masking bits</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp; &nbsp; &nbsp; arm: socfpga: Update Agilex7M SPL data save and restor=
e implementation</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp; &nbsp; &nbsp; arm: socfpga: agilex3: Add Agilex3 SoCFPGA support</di=
v>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp; &nbsp; &nbsp; arm: dts: socfpga: Add Terasic DE-25 Nano Board Suppor=
t</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp; &nbsp; &nbsp; arm: dts: socfpga: Add Agilex5 MDK external GPIO expan=
der support</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
Boon Khai Ng (3):</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp; &nbsp; &nbsp; configs: socfpga: stratix10: Disable mkeficapsule tool=
 build</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp; &nbsp; &nbsp; include: configs: socfpga: Add environment variables f=
or distro boot</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp; &nbsp; &nbsp; configs: socfpga: Add QSPI support for Cyclone 5</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
Chen Huei Lok (12):</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp; &nbsp; &nbsp; drivers: clk: n5x: Fix incorrect EMAC clock source sel=
ection</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp; &nbsp; &nbsp; drivers: clk: n5x: Use FIELD_GET for EMAC clock source=
 selection</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp; &nbsp; &nbsp; arm: dts: socfpga: n5x: add DDR retention calibration =
backup nodes</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp; &nbsp; &nbsp; arm: socfpga: n5x: enable QSPI mailbox before DDR init=
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp; &nbsp; &nbsp; configs: socfpga: n5x: enable required configs for DDR=
 retention</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp; &nbsp; &nbsp; ddr: altera: n5x: rename is_ddr_init_skipped() and qui=
eten reset log</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp; &nbsp; &nbsp; ddr: altera: n5x: drop always-false unsigned less-than=
-zero checks</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp; &nbsp; &nbsp; ddr: altera: n5x: reconfigure DDR when mem-clk handoff=
 changes</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp; &nbsp; &nbsp; ddr: altera: n5x: Replay PIE handoff on DDR retention =
restore</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp; &nbsp; &nbsp; ddr: altera: iossm: wait for mailbox ready before comm=
ands</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp; &nbsp; &nbsp; arm: socfpga: spl: skip HPS SMMU secure config when no=
de absent</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp; &nbsp; &nbsp; reset: socfpga: add legacy peripheral reset compatibil=
ity Kconfig</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
Dinesh Maniyam (3):</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp; &nbsp; &nbsp; mtd: rawnand: denali: add NAND_DENALI_SKIP_BBTSCAN_SPL=
 Kconfig</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp; &nbsp; &nbsp; mtd: rawnand: allow SYS_NAND_BLOCK_SIZE when SPL_NAND_=
CADENCE is set</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp; &nbsp; &nbsp; arm: dts: socfpga: enforce MMC fifo-mode for high-memo=
ry access</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
Jit Loon Lim (1):</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp; &nbsp; &nbsp; drivers: clk: n5x: update comment to describe PLL bypa=
ss</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
Mahmoud Komaiha (1):</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp; &nbsp; &nbsp; arm: socfpga: fix dead guard on board_spl_mmc_get_uboo=
t_raw_sector()</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
Tien Fong Chee (8):</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp; &nbsp; &nbsp; misc: fs_loader: Add QSPI RAW offset loading support</=
div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp; &nbsp; &nbsp; ddr: altera: n5x: Add self-refresh support in DDR4</di=
v>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp; &nbsp; &nbsp; ddr: altera: n5x: set DDR init progress bit for watchd=
og recovery</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp; &nbsp; &nbsp; ddr: altera: n5x: re-init DDR when double-bit ECC erro=
r is detected</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp; &nbsp; &nbsp; ddr: altera: n5x: re-init DDR after watchdog reset fro=
m init hang</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp; &nbsp; &nbsp; ddr: altera: n5x: return error on invalid DDR controll=
er type</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp; &nbsp; &nbsp; ddr: altera: n5x: use correct cast for reset status re=
gister read</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp; &nbsp; &nbsp; ddr: altera: n5x: fix debug log typo</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp;MAINTAINERS &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &=
nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;=
 &nbsp;| &nbsp; &nbsp;1 +</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp;arch/arm/Kconfig &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nb=
sp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; | &nbsp;=
 &nbsp;1 +</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp;arch/arm/dts/Makefile &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp=
; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;| &nbsp; &nbsp;3 +=
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp;arch/arm/dts/socfpga-common-u-boot.dtsi &nbsp; &nbsp; &nbsp; &nbsp; &=
nbsp; &nbsp;| &nbsp; &nbsp;4 +</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp;arch/arm/dts/socfpga_agilex-u-boot.dtsi &nbsp; &nbsp; &nbsp; &nbsp; &=
nbsp; &nbsp;| &nbsp; &nbsp;1 +</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp;arch/arm/dts/socfpga_agilex3_socdk-u-boot.dtsi &nbsp; &nbsp; | &nbsp;=
185 ++++</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp;arch/arm/dts/socfpga_agilex3_socdk.dts &nbsp; &nbsp; &nbsp; &nbsp; &n=
bsp; &nbsp; | &nbsp;222 ++++</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp;arch/arm/dts/socfpga_agilex5_de25_nano-u-boot.dtsi | &nbsp;158 +++</d=
iv>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp;arch/arm/dts/socfpga_agilex5_de25_nano.dts &nbsp; &nbsp; &nbsp; &nbsp=
; | &nbsp;175 ++++</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp;.../dts/socfpga_agilex5_socdk_modular-u-boot.dtsi &nbsp;| &nbsp;151 +=
++</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp;arch/arm/dts/socfpga_agilex5_socdk_modular.dts &nbsp; &nbsp; | &nbsp;=
 82 ++</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp;arch/arm/dts/socfpga_arria10-u-boot.dtsi &nbsp; &nbsp; &nbsp; &nbsp; =
&nbsp; | &nbsp; &nbsp;4 +</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp;arch/arm/dts/socfpga_arria10_chameleonv3.dtsi &nbsp; &nbsp; &nbsp;| &=
nbsp; &nbsp;1 +</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp;arch/arm/dts/socfpga_arria10_mercury_aa1.dtsi &nbsp; &nbsp; &nbsp;| &=
nbsp; &nbsp;1 +</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp;arch/arm/dts/socfpga_n5x-u-boot.dtsi &nbsp; &nbsp; &nbsp; &nbsp; &nbs=
p; &nbsp; &nbsp; | &nbsp; &nbsp;1 +</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp;arch/arm/dts/socfpga_n5x_socdk-u-boot.dtsi &nbsp; &nbsp; &nbsp; &nbsp=
; | &nbsp; 13 +</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp;arch/arm/dts/socfpga_soc64_u-boot.dtsi &nbsp; &nbsp; &nbsp; &nbsp; &n=
bsp; &nbsp; | &nbsp; 18 +-</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp;arch/arm/mach-socfpga/Kconfig &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbs=
p; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;| &nbsp; 23 +</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp;arch/arm/mach-socfpga/board.c &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbs=
p; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;| &nbsp; &nbsp;4 +-</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp;arch/arm/mach-socfpga/include/mach/handoff_soc64.h | &nbsp; &nbsp;1 +=
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp;arch/arm/mach-socfpga/include/mach/system_manager_soc64.h | &nbsp; &n=
bsp;3 +-</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp;arch/arm/mach-socfpga/spl_agilex7m.c &nbsp; &nbsp; &nbsp; &nbsp; &nbs=
p; &nbsp; &nbsp; | &nbsp; 16 +-</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp;arch/arm/mach-socfpga/spl_n5x.c &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &n=
bsp; &nbsp; &nbsp; &nbsp; &nbsp;| &nbsp; &nbsp;7 +-</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp;arch/arm/mach-socfpga/spl_soc64.c &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; =
&nbsp; &nbsp; &nbsp; &nbsp;| &nbsp; 11 +-</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp;arch/arm/mach-socfpga/wrap_handoff_soc64.c &nbsp; &nbsp; &nbsp; &nbsp=
; | &nbsp; &nbsp;7 +-</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp;board/keymile/secu1/socfpga_secu.env &nbsp; &nbsp; &nbsp; &nbsp; &nbs=
p; &nbsp; &nbsp; | &nbsp; &nbsp;1 -</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp;configs/socfpga_agilex3_defconfig &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; =
&nbsp; &nbsp; &nbsp; &nbsp;| &nbsp; 10 +</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp;configs/socfpga_agilex5_de25_nano_defconfig &nbsp; &nbsp; &nbsp; &nbs=
p;| &nbsp; &nbsp;7 +</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp;configs/socfpga_agilex5_modular_defconfig &nbsp; &nbsp; &nbsp; &nbsp;=
 &nbsp;| &nbsp; &nbsp;7 +</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp;configs/socfpga_n5x_defconfig &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbs=
p; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;| &nbsp; &nbsp;4 +</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp;configs/socfpga_stratix10_defconfig &nbsp; &nbsp; &nbsp; &nbsp; &nbsp=
; &nbsp; &nbsp; &nbsp;| &nbsp; &nbsp;1 +</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp;doc/device-tree-bindings/misc/fs_loader.txt &nbsp; &nbsp; &nbsp; &nbs=
p;| &nbsp; &nbsp;8 +</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp;doc/device-tree-bindings/ram/intel,sdr-ctl-n5x.txt | &nbsp; 44 +</div=
>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp;drivers/clk/altera/clk-mem-n5x.c &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &=
nbsp; &nbsp; &nbsp; &nbsp; | &nbsp; &nbsp;7 +-</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp;drivers/clk/altera/clk-n5x.c &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp=
; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; | &nbsp; 17 +-</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp;drivers/ddr/altera/Kconfig &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; =
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; | &nbsp; 11 +</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp;drivers/ddr/altera/iossm_mailbox.c &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;=
 &nbsp; &nbsp; &nbsp; | &nbsp; 49 +</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp;drivers/ddr/altera/sdram_n5x.c &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nb=
sp; &nbsp; &nbsp; &nbsp; &nbsp; | 1079 +++++++++++++++++---</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp;drivers/misc/fs_loader.c &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &n=
bsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; | &nbsp; 99 +-</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp;drivers/mtd/nand/raw/Kconfig &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp=
; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; | &nbsp; 14 +-</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp;drivers/mtd/nand/raw/denali.c &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbs=
p; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;| &nbsp; &nbsp;4 +</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp;drivers/reset/Kconfig &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp=
; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;| &nbsp; 12 +</div=
>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp;drivers/reset/reset-socfpga.c &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbs=
p; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;| &nbsp; 30 +-</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp;include/configs/socfpga_agilex3_socdk.h &nbsp; &nbsp; &nbsp; &nbsp; &=
nbsp; &nbsp;| &nbsp; 33 +</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp;include/configs/socfpga_common.h &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &=
nbsp; &nbsp; &nbsp; &nbsp; | &nbsp; 19 +-</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp;include/configs/socfpga_cyclone5_socdk.h &nbsp; &nbsp; &nbsp; &nbsp; =
&nbsp; | &nbsp; 18 +</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp;include/configs/socfpga_dbm_soc1.h &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;=
 &nbsp; &nbsp; &nbsp; | &nbsp; &nbsp;3 +-</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp;include/configs/socfpga_mcvevk.h &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &=
nbsp; &nbsp; &nbsp; &nbsp; | &nbsp; &nbsp;1 -</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp;include/configs/socfpga_soc64_common.h &nbsp; &nbsp; &nbsp; &nbsp; &n=
bsp; &nbsp; | &nbsp; &nbsp;6 +-</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp;include/configs/socfpga_vining_fpga.h &nbsp; &nbsp; &nbsp; &nbsp; &nb=
sp; &nbsp; &nbsp;| &nbsp; &nbsp;3 +-</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp;include/fs_loader.h &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; =
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;| &nbsp; 33 +=
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
51 files changed, 2405 insertions(+), 208 deletions(-)</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp;create mode 100644 arch/arm/dts/socfpga_agilex3_socdk-u-boot.dtsi</di=
v>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp;create mode 100644 arch/arm/dts/socfpga_agilex3_socdk.dts</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp;create mode 100644 arch/arm/dts/socfpga_agilex5_de25_nano-u-boot.dtsi=
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp;create mode 100644 arch/arm/dts/socfpga_agilex5_de25_nano.dts</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp;create mode 100644 arch/arm/dts/socfpga_agilex5_socdk_modular-u-boot.=
dtsi</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp;create mode 100644 arch/arm/dts/socfpga_agilex5_socdk_modular.dts</di=
v>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp;create mode 100644 configs/socfpga_agilex3_defconfig</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp;create mode 100644 configs/socfpga_agilex5_de25_nano_defconfig</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp;create mode 100644 configs/socfpga_agilex5_modular_defconfig</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp;create mode 100644 doc/device-tree-bindings/ram/intel,sdr-ctl-n5x.txt=
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp;create mode 100644 include/configs/socfpga_agilex3_socdk.h</div>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div><br>
<div style=3D"font-family: Calibri; text-align: left; color: rgb(0, 0, 0); =
margin-left: 5pt; font-size: 10pt;">
Altera Confidential</div>
</div>
</body>
</html>

--_000_CHBPR03MB9595353948CC41A4239754172EA7552CHBPR03MB959535_--
