Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B323606A32F
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 03:25:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=FWEBDoWU;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=XT6YM/DQ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C5DA180FB0;
	Wed,  2 Dec 2026 03:25:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DZEGBgRL6xnP; Wed,  2 Dec 2026 03:25:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E145A80FAA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796181900;
	b=Ggwhh3xtkFct5QydgT4AtVgYTlCkmor2KymVceeojAcMZDa44I2qM+b2xSpxQPCflExL
	 e3/5pEd2lYqGHsfN60pWnpoA8KeD/9hELaJXmqaWJq4ail8ZThOdxH8HRbL1SSUAzx+SV
	 Db/DBsY75xP0hFdmbwKCxV9q+O9gqrXOyDhSC526DUOBipmWcJU1ynZKNgj7na8+dQCfZ
	 Zu5Z6fn/zVsnt0DsLagn4OKbaZRkhIe68OGGNipPonT/7Ry8MaNQMykgZHbI4U4Ggei5G
	 BA/+10qiQpGAmY2AC/d6BbSH0hgQuXPTf5L/cmN4d/iFPdIFz3Kyd/9agI+8Rb0PFOg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796181900;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-AtpMessageProperties:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=vyE+XUfJwiIzSIHMz5UuuETMcD4OEzAr6BhsiTW+qXY=;
	b=om5SXw4mMWHIRtbxJJFXMO4AfoOcm+tr+nYtV0qokqjZ576AhXlMkfjc2jJ2kNb6LN93
	 2gmVmeql3WctrGgE3/atuuip/cM0w6adPP4vGKqoDK5Btf5x2JjkYfDHhgq7QhB8s6Fnp
	 N9CpLtM0fTyMzUyQtVIWvmHfg+rDRzkrijmdNVb81Jx5JfNqaxbjvGsuR1jMJC+WMoLUw
	 mJJOwDyykC7pdCqyHjTk6IyIEWaVYPlLoIIRUzM/d3lo7nFxtQOkThCxrWQdQ2e6v4QTm
	 Tio64edI8CBbaYT5MNQGz7mV8I73SnXMUYRH25+haQtSXYRMVU+RlW85gEKE7RznNWg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=altera.com;
	dkim=pass header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b="XT6YM/DQ";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796181900;
	bh=vyE+XUfJwiIzSIHMz5UuuETMcD4OEzAr6BhsiTW+qXY=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=FWEBDoWU8uhtiR0F+IgFZlWntQGxcPx5CPaSyOUHgaLZwD3NqPEV8Rzpti8jKipfD
	 4tdGx/hqooWe2Q4AnY3BbyRPhyksmvNO+wngAwrFBJsUETa0oES3mNI51g+Ds66VJy
	 BzNZjJAcblfu6FYB2G3kYFuhz9WrMk3qAykw0VAz0FWDJZD1D5eTwNnsYZ9sHjzX3H
	 b6GNEsiVMJFNJ/7e6bgo2fsFbofMXUer0XrBz1ZRKlkRmowoujVbaOO5FvEj4i9EUH
	 7+HH3qnWbmnxtZGCmmvoKvLrj9Zdn+BvgT7FcONU1mfcjmSeTvC+rPLtpKXWs3Rt/b
	 9Ay15i+C+7DZQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E145A80FAA;
	Wed,  2 Dec 2026 03:24:59 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 5ECB0427
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 03:24:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 452DB80FAB
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 03:24:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UAcgwvcVSvkf for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 03:24:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2B0BB80FA7
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c107::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c107::3;
 helo=ph0pr06cu001.outbound.protection.outlook.com;
 envelope-from=alif.zakuan.yuslaimi@altera.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256
 header.s=selector2 header.b=XT6YM/DQ
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c107::3])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2B0BB80FA7
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 03:24:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vyE+XUfJwiIzSIHMz5UuuETMcD4OEzAr6BhsiTW+qXY=;
 b=XT6YM/DQkhWB/Tr278scsnLzmrwzkO0+qAo053G3zGMTR/3lqiY8vg+csrB2sI2bjuKeP3xHOrhgGCS7nNKdRe+xd39+UMli3ZWykPIM2LEHRrXOGhBOZDH4KP4j07oA0iDVRUuteNyIWH1PzfxnirxPUOVPLFWKCbYVshQ6vJTVJMfUbR7vrsYJe29kXeCUgJF2xV4mEsiyuxeSv3vlexvv3PhPjETcUuc1h+dyjbWoeXNuQJYDUu7JJQpOrAnIEFEVevhvXPv+i93Zr3QDsYrqGCj+zn6NAeethLR4vxHtgOPsF3aHibD/e0W8dQtEmRqA5VaHjBYBRNsP0lQU0Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from PH7PR03MB7063.namprd03.prod.outlook.com (2603:10b6:510:2a4::6)
 by IA3PR03MB8022.namprd03.prod.outlook.com (2603:10b6:208:508::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 03:24:49 +0000
Received: from PH7PR03MB7063.namprd03.prod.outlook.com
 ([fe80::f6cf:4203:1cbc:cd21]) by PH7PR03MB7063.namprd03.prod.outlook.com
 ([fe80::f6cf:4203:1cbc:cd21%4]) with mapi id 15.21.0662.012; Wed, 2 Dec 2026
 03:24:49 +0000
From: alif.zakuan.yuslaimi@altera.com
To: U-Boot Mailing List <u-boot@lists.u-boot-project.org>
Cc: Marek Vasut <marek.vasut+socfpga@mailbox.org>,
 Simon Goldschmidt <simon.k.r.goldschmidt@gmail.com>,
 Tien Fong Chee <tien.fong.chee@altera.com>, Tom Rini <trini@konsulko.com>,
 Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>
Subject: [PATCH 0/2] MAINTAINERS: update Agilex SoCDK maintainers
Date: Wed,  2 Dec 2026 11:24:32 +0800
Message-ID: <20261202032434.9535-1-alif.zakuan.yuslaimi@altera.com>
X-Mailer: git-send-email 2.43.7
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR03CA0161.namprd03.prod.outlook.com
 (2603:10b6:a03:338::16) To PH7PR03MB7063.namprd03.prod.outlook.com
 (2603:10b6:510:2a4::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR03MB7063:EE_|IA3PR03MB8022:EE_
X-MS-Office365-Filtering-Correlation-Id: 64d60b32-9371-4a6d-4138-08df5023d1fe
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|18002099003|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261102123227099003|261021121427099003|261021123027099003|261022105027099003|261009223027099003|55112099003|11063799006;
X-Microsoft-Antispam-Message-Info: XB4047TgwoHGHfVXsv3U8l9QVuXBIuJnTqTmRvC/rTOY4PG8FULlHrejDc4hNrSqXi+6CW2R0ZBPYNhq+5uuZXzqv/0IPWGArhceDL6Vbv3cF5UZi/jea6FPNPt+yYXZtaginqysEKwNpKrLfL8Zs6mgyitnmgBZ2THVzw3DxOmOq9sPtJ8ec06h9MX/UzTjSEbGVLZuH7juXCdURm6oTRZbvogIZd0i0XjsRoyZPoF/fdwnnisUL4G2hzO69u4cuW8sjSQrhlw7pJmxishxjATNVqu6yAI/fu/zhr4OEqUQ1iXKaUMP2T/cHkcnafCtll9tpSqFWbBRfBXX1gbkiHedmRaRAN+Jh1geQQYMj/xzemmCGvfBd6JaFfxphTdZ+eGilomiCGRfHo6suTTNM3qXVLmDyvlgQyHErgfbAELEfiSUsccOkYIud6cb7uTHv7MoveYkFVl1yRVrAh3up5C2eTG7IcvLeGGDQ79tl23+rPtJsZ/rhJHPjSQ3yYXOUAREuNS8qMdKZwaD9pzaBbBlZQXfIwWLXHZRuvKMtHjQmimLxciQHMLsI38NDtrfNUvOsthWpvPLr95pQQTKq07M5edN7m9yDsW43JjDP5U8fHwnKg41wPoFcvcXVd97
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR03MB7063.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(18002099003)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261021121427099003)(261021123027099003)(261022105027099003)(261009223027099003)(55112099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ppfkUWjIq0zVYXVGc3kG4qE3kG9W80mr51WAL1ABjVwVNauj5NHbjM+lw4Ix?=
 =?us-ascii?Q?LlPAwInAnlb3cCsCSek0srRgYO+z3PPKo+arYSJ6lDRAaZXFJt0gZnaOfUUh?=
 =?us-ascii?Q?OEpFIXOJBIdvJwcbiCdtVNWcnej3SNp2bvFNnevDsZwPhtyQgFIv9lYDHgea?=
 =?us-ascii?Q?rqzdx/cXtBXa+J3fAI9kSVDWFsZJT/LjV24yiQpzBhS+Cp87RG7tB5vnddBs?=
 =?us-ascii?Q?WePRiHnqGyOyZ8Bd2yUrdGPsBI77qW3l6mOlvuckK5L9xAElPPq21jH+eGiq?=
 =?us-ascii?Q?fVKI4lOGB49Jl3tMi+eT2i5fAW5XDmzNtMNaM7shMzL/+WWjpjQPvQaPrrB6?=
 =?us-ascii?Q?h+ZRHnfKMCSTCP5zCRSc0F2/z6jh8eUcADYW+1Kzp4HvE09JW4/GmymWNRjZ?=
 =?us-ascii?Q?8E4AyxnVaBgNB4zcmuQteArnSwKQFsBgKIJcapJOuUz4SA3fK6RiKFOCQB4E?=
 =?us-ascii?Q?OT4ZjR2JJ74AadjhRbJJRLiBFWyGekG7LtrKC8Ea6e3HlZN4zTiEIJkRL0Pd?=
 =?us-ascii?Q?YeUfrTPCGNEGJeh1cLjz4Vg61ASlS6QKfoygqBrc21tAIx4J+h4S+rxS0LWo?=
 =?us-ascii?Q?3cf+37bIyQ6J0lE+6U/NytQtbBmshq/ihRsV884icXDQ4Ci/SwipxYSrUuSs?=
 =?us-ascii?Q?+O6KelpbtYRqdhVTYdGfn/F3FBHD1FfZRhwLtvaQftFAlzfcvS3BHdF7GZWE?=
 =?us-ascii?Q?+79VwAtH6kV0R0nXj/LXnMTZa3s+ne414Mvgu0fgxCuVRkKb+xfwSMmCxMYI?=
 =?us-ascii?Q?coUowpQjoZrJRVETZTVr3/+FC7C8EuTeaBp/2YF7u6ApRZXiNc7EF9OkCaUc?=
 =?us-ascii?Q?x1r3xAsP7AqiUpUphKPkjTRQ8q1fRbvdxHDUuSfxrs5ZveahUGlcBbknFbTX?=
 =?us-ascii?Q?3GRVl8wDN/0XVRMOEWIXnM84ZtGkCVZfL07OWn2uMmoboqOTstB8nnnrBIv0?=
 =?us-ascii?Q?TpUNLgG0KlchFI8xTKvIIxj1U04Vn/6mQYh5vMn5p4LPnr9b0ND/3vIHxyl3?=
 =?us-ascii?Q?J1cK9QMciRksvHWkWzUfr6MNgrfFGhizCWiVqeYZn//UKKUbG829uRKaK6Q7?=
 =?us-ascii?Q?zBlBa7XYEut33csTgkHAaCwygl4U3LpdhnMXYP+sKYDCOIJPnpbWJE7tuYxv?=
 =?us-ascii?Q?4K7Rk6EgVuGQjMw9WpQoVa7cH+1AP/Qy5tdYMU9seq8xkuicY9OxH50hb+0a?=
 =?us-ascii?Q?sLn5+O6HNaYdEl1HBKbHcT+8a9bNNIII//JzZj54RbNxm67epTunDoqbuM66?=
 =?us-ascii?Q?N4O04rvowdYMSiaN+4vWBv5q5vVy4uiB9avlYecyHUK0E0SWsps3S7plF97u?=
 =?us-ascii?Q?Lqz7tdUoI7qvabZ2bW5cXN+p1lfWx5KoWUGuObECQoeuyhN6EMYCGUcVUvNK?=
 =?us-ascii?Q?Y8MPSV8wgrkYiShd0ON2DS9hv5gPGoW6VOzch8zdTUfi2yBphJGMI1O5S8c6?=
 =?us-ascii?Q?OKfbCsZKYeDI2pzOWScGZ9p1811WuitCf4uPTZOlfbkEBJoS8k5Wjb/eZ/wd?=
 =?us-ascii?Q?HoumhvnrcsHUIuxCAd+5+qQdWhodCKJWtVfrhFP8IZUBxvQQ21Lp85y1OIKu?=
 =?us-ascii?Q?tOZVSaV5SeAq2jSbbg3Ay2Pf0zkzqOVczaG6nQXJpjznAE1Ry7f8jccf8wFX?=
 =?us-ascii?Q?qbuQ81V3GGCDaIkLv6to2wlQc6Nh3J1NZLfr9otNvgYhrNkSaOqj9wqT7zvf?=
 =?us-ascii?Q?wZhtw2klX48ymVTDizX/NgZpt7nWlyzyRttn1u6tQiD+JJxeBg11xAwh/DEI?=
 =?us-ascii?Q?PICnGM0kSg5bQKs9mF8U/K+lp9OS8nE=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 64d60b32-9371-4a6d-4138-08df5023d1fe
X-MS-Exchange-CrossTenant-AuthSource: PH7PR03MB7063.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 03:24:49.2722 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: eoTBCOvaetfAhgjQWib2A6tUfVsyKhE02tv0e2Avy8dhVjC5q70ewJSwQKY/gjAD7JDks4eS5S6w5hW3otQcwt2S02atFnLMZSQl5gVtr38=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR03MB8022
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>

Update the Agilex SoCDK MAINTAINERS entries to reflect current
ownership.

I have been contributing to Agilex SoCDK / Agilex7 boot support,
including the series "SoCFPGA: Update Boot Support for Agilex7/7M
in U-Boot" [1]. My patches there covered Agilex clock and DT
updates, DT-based firewall setup, SPL save/restore and ASYNC IRQ
enablement, SPL watchdog support, system-manager bring-up, DDR
secure-region and ACF handling, distro-boot environment, and
SoC64 L2 / warm-reset paths. That work was tested on the
Agilex7/7M devkit with QSPI (UBI/UBIFS), SDMMC, and RAM boot.

Patch 1 adds myself as a maintainer for the board and the VAB
defconfig. Patch 2 drops Ley Foon Tan, Chee Hong Ang, and Siew
Chin Lim, who have left the company and whose listed email
addresses are no longer valid.

[1] https://patchwork.ozlabs.org/project/uboot/cover/20250804012501.21811-1-alif.zakuan.yuslaimi@altera.com/

Alif Zakuan Yuslaimi (2):
  MAINTAINERS: agilex-socdk: add myself as maintainer
  MAINTAINERS: agilex-socdk: drop departed maintainers

 board/intel/agilex-socdk/MAINTAINERS | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

-- 
2.43.7

