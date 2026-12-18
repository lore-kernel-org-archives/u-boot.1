Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37F40606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 16:40:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=vxyZfHCp;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=av0ZtNO2
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A52BB410AB;
	Fri, 18 Dec 2026 16:40:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DJiSXNPGBjD9; Fri, 18 Dec 2026 16:40:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9EC3D40FC5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797612035;
	b=sc+nMsp6KJkcxvg8gFa5dzu8q/mg9ERW7e3d0UvpK+/b6iZ94Hj3K5Dxe1TLiKyR+9kv
	 OdRFKk17JTRM2TbhdyxV3srb82P7R0Mrdci/AO+RXvLvN98/0WOtS/PTs7qUJQi+o05DR
	 76AibfWoyuJDjEaUxmCLI0tS89UbMvrTpoIcYbxwdNVY24PkDE4oNq4HMOPODCCYgpKAq
	 DhHyPan92MbMB0/2fXMSPBfapu8oFDuribj2oP/kUZ9KWIWj7RzbaRT4gGQ97MimmJGfV
	 j3IBgJV5Wo8Ip3JSCUFqnJjiDoR5H9+FaeoMr9fheTGF7YC374sFYfsZFqWlvGQPs1A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797612035;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=aOeVGnEo8jaA3jkX8+rR1VT1UVnrEvsY7jbD3K5snRk=;
	b=bbJG6rmXDfVx0IiS5f0JOwS56RfUGqlkCr9AMh3vFPRJYBfXrd0+WD9Zkz1dqGF3IE/B
	 1oRcA5Z8LZTm8GqesFJg4hx1wM4WAYV+pqMPrArtM2XikprXAViKEx/U54feWcseJmwPz
	 hKZDa40ziL0+FbgWq6CCk8bggzpnJzV3na9A4l53QwwILuhZqv2VPEaL1v6qJ1F4Zt6T3
	 JhtvzYUzdTO/nKflozWcewuWHaCf78/AYBpUf6j6p4BHaYhLOxJv1D0dZZU7wjPHyhoAB
	 68OC6YKgx2letSv2demeR412rHQ9Y+lSOyniT0HBeJtICNIwHkMDad5eSp0UzCjTMCA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=av0ZtNO2;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797612035;
	bh=aOeVGnEo8jaA3jkX8+rR1VT1UVnrEvsY7jbD3K5snRk=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=vxyZfHCpOzVVcdE/Fd5WeE/pDkmlzrlXHM7qTy3XVrfQUf18O1w6hbtbnJKgxvZ1x
	 cjwNCAlkWVAhtzw1cBy3DKzsiysZUF8cxbDPawkJ0z7+/q9YezStreJ3Pf+jt6ZCby
	 dRcz2EmMO8mvgkoLmhgwK3nuHjmxJW0Eq7NB3JQiejM9AfhMSW7VxKm7cSJEI9h3jj
	 wRyeAu/xJNLyblGlda0X+LZvngnakGk4xdpAKmkLVgPk8x3DXagd66X8uQZ32edIMh
	 ywXf0ywuteFW5f7F+TCX3sVGFrIcMUJ/RQ2//a+oEHBoIXdZdxxtm/ZhoNjeUm0Z7Z
	 Nkay9yeoBnOqg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9EC3D40FC5;
	Fri, 18 Dec 2026 16:40:35 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7286DD7
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 16:40:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6425740FC5
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 16:40:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2zObAp7AxwMm for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 16:40:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3140B40FC4
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:d406::2"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:d406::2;
 helo=os0p286cu010.outbound.protection.outlook.com;
 envelope-from=yangshiji66@outlook.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256
 header.s=selector1 header.b=av0ZtNO2
Received: from OS0P286CU010.outbound.protection.outlook.com
 (mail-japanwestazolkn190110002.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:d406::2])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3140B40FC4
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 16:40:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aOeVGnEo8jaA3jkX8+rR1VT1UVnrEvsY7jbD3K5snRk=;
 b=av0ZtNO2I52uBFDeHxjdoZLpoIAyEmqO+RfKUOd1yZe1CnbZeHg8CVy5FD0ozK3KFzNdj1euBpgFdd0Tqt/OlanbZn4rILCq+FMitFQPWH9lIPoOtOKHg5fODDJuKirS+axnoPiQ+6EnFQnIHnXmOotdiPLaGumTFQxY9wELRYL12fm4AgbZS86gb36yRSD52/mydo5/Kwc17qwhOoZ5UKYdyMzp+ePWpDYilJXWYZbPjbZSEHtJGQuXcFrqVM86D201gssC2TjjUO3usUWHIZTrI6TpgKX1m/qvdyNZmkJRRGPk6zXVIko0ltaXPYS49c1XLbjjWGrsXx5AexOKaQ==
Received: from OSCPR01MB15019.jpnprd01.prod.outlook.com
 (2603:1096:604:3ab::14) by TY5PR01MB18158.jpnprd01.prod.outlook.com
 (2603:1096:405:3eb::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Fri, 18 Dec
 2026 16:40:27 +0000
Received: from OSCPR01MB15019.jpnprd01.prod.outlook.com
 ([fe80::d06:4844:6b2f:9fa2]) by OSCPR01MB15019.jpnprd01.prod.outlook.com
 ([fe80::d06:4844:6b2f:9fa2%4]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 16:40:27 +0000
From: Shiji Yang <yangshiji66@outlook.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>,
	Shiji Yang <yangshiji66@outlook.com>
Subject: [PATCH v2] cmd/meminfo: fix top lmb information
Date: Sat, 19 Dec 2026 00:39:49 +0800
Message-ID: <OSCPR01MB15019E826CE13922782DB6C78BC5C2@OSCPR01MB15019.jpnprd01.prod.outlook.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2P153CA0011.APCP153.PROD.OUTLOOK.COM
 (2603:1096:4:140::14) To OSCPR01MB15019.jpnprd01.prod.outlook.com
 (2603:1096:604:3ab::14)
X-Microsoft-Original-Message-ID: <20261218163950.857212-1-yangshiji66@outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OSCPR01MB15019:EE_|TY5PR01MB18158:EE_
X-MS-Office365-Filtering-Correlation-Id: 3ff9574f-afc0-4716-b44a-08df5d259ebb
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|8060799015|23021999003|260925184616899003|5062599005|22091999003|24121999003|12121999013|19110799012|5072599009|15080799012|24021099003|25010399006|51005399006|440099028|4302099013|3412199025|12091999003|10035399007|40105399003|1602099012|1710799026;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?zoxjXY1qvni+bmETpC3+RQC++aKYMiZn9HX8yE7onrHMA75cBs46AfqVTuc4?=
 =?us-ascii?Q?gbtaPc/7d/xZN5u5A5Bj2hfX+3S76zUCRXUi0LklH3OUkuic6ERDAEM4/Oxy?=
 =?us-ascii?Q?2TEIa8r++tiDCZADjljjM/FudNM/Vf2pk3Jwi4VfWgfRJyCdGwhzG+SJfUFt?=
 =?us-ascii?Q?9N8fZPJMYZGinyfjhtVy/SFGI6wBvngI1OrMbwZs6jG/HVBMOKSpbI72s86+?=
 =?us-ascii?Q?4ATBCyIdpx/HnAlrmbnv6EOol4/GmWno1ZNJzSr61lGXbIbgLUj51O8UGfbp?=
 =?us-ascii?Q?7bAtKtSraH2EjLGKVhJD6wrzdBUs+jUiEBsJ7qnhE3k2OOCTJ4DSaEVTYEe4?=
 =?us-ascii?Q?esIS0Rm8ZUmMpe7nGBTgXmK9pVbS+m2C+VuAJbI5j9zfPHxmvuDB1bqlayT2?=
 =?us-ascii?Q?qPcLYTF6179x+y2Rm8TudguxPwx1nqaxs+n09ekYxGNda2Ou7a4Xyzukxx1g?=
 =?us-ascii?Q?fGRg9e18mzuxchwtoaBEDl2tercCjJu9e2ilR5c86Rj0FRjHE7HVYvfp7Bra?=
 =?us-ascii?Q?MBOTAINTHVrmAzrY8rScMN6wNlSwbXIH5hB29qOcWWl/V2C+Hz6GpmW04C1q?=
 =?us-ascii?Q?7QOg3z0Ru+vgKZyQ9Bp/eTbHGp1lGIJaI0po4liBwjQn9JnqSuHQW9gbA+d0?=
 =?us-ascii?Q?kfZhLLC8elnfUtOHd6rUkOSg7dBNgjTG0zzfTkvTup3nvTLJpLsMBaNDPIHd?=
 =?us-ascii?Q?XsmbECGtwNqX86SNfGRGqewQRpUxoJd0/f32iyL63/zoMQdrYOYHBXcswVYr?=
 =?us-ascii?Q?ABy/cG5SXqlvjdyFRlpP5SPKw/FThcIPeG+NElZzuMbs8mfQZfrkMWIO6TI1?=
 =?us-ascii?Q?GFhcFQl1+6i1zxJHg+n4bgaD6bdKoTB0NAFvTGnMUmRtKriyD7k6Vt/QAvIq?=
 =?us-ascii?Q?Y/+8207EXtxBK3/60JBC7OWgCyHeWrmIBksjGMxaoatXtOlRVm8TY8P6nytB?=
 =?us-ascii?Q?pjsf9APv0siCUc+l8kfZfynXJCFu8a3qEg6llairDWDMOeaYxeA+/83jIaLh?=
 =?us-ascii?Q?Cn5TCTGdVUCuaIVCLPwY0RQUg9S7YBcs0x53aMKDn4+S4gYAagtiLyXMDuqe?=
 =?us-ascii?Q?/BIGfM6v4NSZSqM8+PotT+yiY0GSG3TkwyiiQ7h5Pf1gw9K9K3+rtDSWGWE8?=
 =?us-ascii?Q?tyshfAXvRxaF3hQaVLmwPc4PNn3giQGaMrPGlYwKSRBc4I6fB3NIPSc=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?lT9WntOgXtshjs3u01hOjDZmGm8yz52H+L3WoMEK0Rgur2bqfQfMh1FVoyoC?=
 =?us-ascii?Q?BeRweNOCDt0xA/04EQkfq5jJijHrXFwzby1G2JG9g/Z31DZghdZKIF/G4aGM?=
 =?us-ascii?Q?vUu0XSxjelZFrbiDurDCK9BUKoOTp3JsPUGn1t1eIuGFR6FbaAaNsjvcXu3/?=
 =?us-ascii?Q?gEqOO20EefHyIToZfFAUBWa+PDEeIOfGRLkLmqA1mFLKNgg1lu4NuMcZpt7F?=
 =?us-ascii?Q?mqoPJDlJx59Q4VvbIcuLGS0QTZLql+GtGAPqYFCFa+aEgWRYLC2wmWbVuPL9?=
 =?us-ascii?Q?lF1m3xPryEQQ2l/AkDOsgQoinde8yvIkcs94UdvBOCg70VKNr279TkBBw3YT?=
 =?us-ascii?Q?c2WSa1FBr3IiP9GPBS9MXN4ZH4S3pOsNtOCIou48Fw2ZYmLc31T47xHFj1jd?=
 =?us-ascii?Q?1bY1lwljp6BirF4qbnp3d6IgfKRgG6uVlXJMlg+x7VgoxeljSEeTviNntX19?=
 =?us-ascii?Q?dzM3N6+ZmHVzNWUXSaW1JS6+g/mJoPLRSG/AqLQTjTrDmNJ5TS1pQCGMBoXG?=
 =?us-ascii?Q?0ykuLQS4ZOoq9qR/qzAXBWY5lFxTbjKI5VwQ9/f7Ah2hiXULdq5eC7pCbNj/?=
 =?us-ascii?Q?wS/DN3xHNE3J6USfLtOZox3y/NCxjoZAhavqK6G2cf5GXCBXYDVLBQxn26DF?=
 =?us-ascii?Q?ihde9vtqDxm28LFb2zrlj1gjZpENHZSje3aJQ8f3wmrUq6czk78i5LrR7PrD?=
 =?us-ascii?Q?04MioQOJh4cl7pEkqE2ykQF/x6OOPReKAMsV8CXKOehitHp7rFMVZlT1JehJ?=
 =?us-ascii?Q?c2ZISiqxIIeNT5OBgEHJ2diHwaAVGD5fM3nxX+v47vpVW5+jh6gdYVDR5gU1?=
 =?us-ascii?Q?EYMsBm4Bd0MVdR/QMwVSqN7rbpHmwFZXR072iauJ17OPF6yjpKnW3t4oR6qj?=
 =?us-ascii?Q?jJdIlwBPLIcy1cptDxDKEggwDWDtYnjKHHQo/yuH3NN0ZQGwmS4iYag9vDDE?=
 =?us-ascii?Q?AdCVA1fdyQPa1SGWZ4zJCgKbocAMpebm8dzaWQJAovJHEk1x9+O2h8fFj+sU?=
 =?us-ascii?Q?E3kdaDkEKfEtxOobJhCEyGsg0WUXUdq2Yk029K4ywJ3Ni+L6Nz7J/e36BZah?=
 =?us-ascii?Q?EuiLRy4qc31C1e/s5e174N3awxJQsS1pCuQq8oHV3+QOBql1rmYSYcFA70Of?=
 =?us-ascii?Q?AqR6VnzQpY9tQRWDo5v1B6JUEJEy4ZdjCN5evDBk4OkODBujmrFS1bHE3tD5?=
 =?us-ascii?Q?VJS/DhC2lY2Om+p0Ox1wIW9LfxudR8ibb/aiRaaxHB2ud/8kwf/oR2GvxF3p?=
 =?us-ascii?Q?wCDHOWYvEGJGyBm9/2ZO1yHssA3l5Qj2/ok3WgNSNbKVP8rGvSLWIw+eUbN2?=
 =?us-ascii?Q?BnwyLOmgoEkLgIRkZTc8SV1W4DnIr/PLiWZqPZcyIHiw9gZ93q25m6uPjh3n?=
 =?us-ascii?Q?gXOSXB7eS9sVOTkpI+iRVVmdsUuD?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3ff9574f-afc0-4716-b44a-08df5d259ebb
X-MS-Exchange-CrossTenant-AuthSource: OSCPR01MB15019.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 16:40:27.2682 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY5PR01MB18158
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Current show_lmb() uses "if (lmb->used_mem.count - 1)" to decide
whether this is the top lmb region. This condition is incorrect:
it is non-zero as long as there is more than one used region, not
whether we are iterating the last entry. Rework the logic to check
index i against lmb->used_mem.count - 1 to detect the last used
region. Compute size accordingly and skip print_region() when size
is zero. We also removed duplicated "*uptop = rgn->base" as this
was already done by the print_region().

Signed-off-by: Shiji Yang <yangshiji66@outlook.com>
---
v1: https://lore.kernel.org/u-boot/OSCPR01MB15019C116B8EF0F0F25638E80BC9E2@OSCPR01MB15019.jpnprd01.prod.outlook.com/

v1 --> v2: Rework the logic and simplify the code.

Before VS After, test outputs:
=> meminfo                                                            | => meminfo
DRAM:  64 MiB                                                         | DRAM:  64 MiB
                                                                      |
Region                Base          Size           End           Gap  | Region                Base          Size           End           Gap
--------------------------------------------------------------------  | --------------------------------------------------------------------
code              83fa0000         5f098      83fff098                | code              83fa0000         5f088      83fff088
malloc            83b9e000        402000      83fa0000             0  | malloc            83b9e000        402000      83fa0000             0
board_info        83b9dfd0            28      83b9dff8             8  | board_info        83b9dfd0            28      83b9dff8             8
global_data       83b9df10            c0      83b9dfd0             0  | global_data       83b9df10            c0      83b9dfd0             0
devicetree        83b9cd10          11fa      83b9df0a             6  | devicetree        83b9cd10          11fa      83b9df0a             6
stack             8339c000        800000      83b9c000           d10  | stack             8339c000        800000      83b9c000           d10
lmb               8339c000        c64000      84000000     ff39c000[1]| free              80000000       339c000      8339c000             0
free              80000000       339c000      8339c000             0  |
=> tftpboot 81000000 u-boot.bin; tftpboot 82000000 u-boot.bin         | => tftpboot 81000000 u-boot.bin; tftpboot 82000000 u-boot.bin
=> meminfo                                                            | => meminfo
DRAM:  64 MiB                                                         | DRAM:  64 MiB
                                                                      |
Region                Base          Size           End           Gap  | Region                Base          Size           End           Gap
--------------------------------------------------------------------  | --------------------------------------------------------------------
code              83fa0000         5f098      83fff098                | code              83fa0000         5f088      83fff088
malloc            83b9e000        402000      83fa0000             0  | malloc            83b9e000        402000      83fa0000             0
board_info        83b9dfd0            28      83b9dff8             8  | board_info        83b9dfd0            28      83b9dff8             8
global_data       83b9df10            c0      83b9dfd0             0  | global_data       83b9df10            c0      83b9dfd0             0
devicetree        83b9cd10          11fa      83b9df0a             6  | devicetree        83b9cd10          11fa      83b9df0a             6
stack             8339c000        800000      83b9c000           d10  | stack             8339c000        800000      83b9c000           d10
lmb               8339c000             0[2]   8339c000             0  | lmb               82000000         2a391      8202a391        1371c6f
lmb               82000000       139c000[3]   8339c000             0  | lmb               81000000         2a391      8102a391         fd5c6f
lmb               81000000       1000000      82000000             0  | free              80000000       1000000      81000000              0
free              80000000       1000000      81000000             0  |

With this patch:
[1] The lmb item with starnge Gap size will disappear by fixing the condition (i == lmb->used_mem.count - 1).
[2] The zero length lmb region will no longer be displayed, a region can not be void.
[3] All lmb region Size and Gap size will be correctly calculated. (2a391 in the test is the tftpboot $filesize) 

 cmd/meminfo.c | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/cmd/meminfo.c b/cmd/meminfo.c
index 69a5b1b51a2..121670cc965 100644
--- a/cmd/meminfo.c
+++ b/cmd/meminfo.c
@@ -44,12 +44,10 @@ static void show_lmb(const struct lmb *lmb, ulong *uptop)
 		 * Assume that the top lmb region is the U-Boot region, so just
 		 * take account of the memory not already reported
 		 */
-		if (lmb->used_mem.count - 1)
-			print_region("lmb", rgn->base, *uptop - rgn->base,
-				     uptop);
-		else
-			print_region("lmb", rgn->base, rgn->size, uptop);
-		*uptop = rgn->base;
+		ulong size = (i == lmb->used_mem.count - 1) ?
+			     (*uptop - rgn->base) : rgn->size;
+		if (size)
+			print_region("lmb", rgn->base, size, uptop);
 	}
 }
 
-- 
2.53.0

