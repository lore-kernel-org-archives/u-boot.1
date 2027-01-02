Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91361606A31F
	for <u-boot@archiver.kernel.org>; Sat,  2 Jan 2027 10:56:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=UCatdgi1;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=EYhWvpkl
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C8BF8406D6;
	Sat,  2 Jan 2027 10:56:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lvDFs9sijpX5; Sat,  2 Jan 2027 10:56:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org D3F95406A8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798887411;
	b=eeauNFgMvzOA9fMRPrFj5RxfMg6hFKbMcXIrkrlD/Gsj9wR0Q+9fW1zIbaEW5Bt3EccH
	 j+037Mwc+g8UmS2ZiyE1AhxsBOqSql+bX0Fg/VlnPGm+QAElfRWMKBkvfHTV30/cSAPej
	 EoOWq8BUijNA7vQ1itVxuTNT1+ndUd+FwS0ycbOOHHk3H/3XA2K2cG6w080IcEtNmD8Z+
	 fKmsHJ0eJ8uAgq0OUyzdVvYUTKMbFZigiRsJw5VptBTzzpNp2KozmBV9qANl7j1Zp+ojE
	 Q4CUbtZ4E5vEAS8jgWBtj9msFQtGYiuKpWlktgjexY8i4YgqHSElj95Urt8aEXRGJKg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798887411;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 Content-Type:Content-Disposition:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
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
	bh=yQ0ySSXf5qBq6SpyCJFebYRnZf9yxHM6KThJg5I6yWw=;
	b=dJZ03vRVfIKp2Xgw1+f/DzOHNpOZxsOdMtQcmwoT8SWB1iLv7rWyvKtmc9RusQYhTPC5
	 8BTrG5Vcyzncrhp9dljHzKkLq/3Ly7Gb+NnCbazIDY7swpvDzYS5n20RqNUjV/YBX1K6B
	 aH5aD/DUtTGdftSGQ4STLazekyuzMce0RG7Te1BKh4QqGJVvF3UiruFDXk2tjYah7khXb
	 MS4hLWsbmkZRTvnFr+99g5W+02pWlthjQwMSdC74WHajc29aJd/xzsXrmU+9DbUT5/LnL
	 XWmhFGU8NZ9Owcy2acg+HpKwXTON999rl1A85HQhe5tzr600bLnyiMPFNx/hN8iU81Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798887411;
	bh=yQ0ySSXf5qBq6SpyCJFebYRnZf9yxHM6KThJg5I6yWw=;
	h=Date:From:To:Cc:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=UCatdgi1rWJaVnznyZ5NoqxyxmA82EyOYEE5ADN0fCtupYjj38qf3LmxaW0lyUcEn
	 5xDidEOoarwFZHVA0knhPwSOfdykdm48vOkK7uIYItYjW6zB22za8iHNIDYly+GBNW
	 6BGbkpp7GG4WymqtivN/UkQAVIhXAJwn5GltAtqL9HfGofnX8UCtxiqyPqHwapi366
	 y0y+q1/ObJGVAGV36ye+3VQlUa4dn1nAmkPl8gxIGgavmNQAKPArkZppuTDgVGqz/6
	 51tkckpFbfMApXuVPp4qHX74bLe792djWAepttBx9/iL29r5I8RB54R1uhoLGNFpFB
	 qubp4uZxbIAhg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D3F95406A8;
	Sat,  2 Jan 2027 10:56:50 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id F3AD72DC
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 10:56:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E54BD60606
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 10:56:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tYP5mj3ymT5N for <u-boot@lists.u-boot-project.org>;
 Sat,  2 Jan 2027 10:56:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org B068B60600
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::5"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::5;
 helo=duzpr83cu001.outbound.protection.outlook.com;
 envelope-from=peng.fan@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com
 header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=EYhWvpkl
Received: from DUZPR83CU001.outbound.protection.outlook.com
 (mail-northeuropeazlp170120005.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::5])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B068B60600
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 10:56:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yQ0ySSXf5qBq6SpyCJFebYRnZf9yxHM6KThJg5I6yWw=;
 b=EYhWvpklBqmIHXcsdMb7D55IcbZSDSebN21lXv0mOO1AkNnDl98CBbd3OQFBpJAYhvB0zUb3qpk9corxTALiMzdrq1mPYtxQwDUu8A49XNclniQAyLi9tOZPYUkeSKKoHYZez1RbhIM5yQK6vUCtJ1aouTOnVj3VFoZJ/RbhuZn2+lRpxE1viTsQsQLd1g+lKYGVYSDumnH65umsxeMOFzJj7R0wHusmKAg5B+xN/xG5+QObdGYx+acwP65Re7Cskkyu+7j75JuJrPmtGUDF43G+EGvUl4nTsgw5Z5BmSxS7UZ0jxzGAMLMMTliPP+xfjXLCxx1beu2iERhn8kfWvg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by MRWPR04MB12046.eurprd04.prod.outlook.com with HTTP via P2P;
 Sat, 2 Jan 2027 10:56:42 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0779.012; Sat, 2 Jan 2027
 10:56:42 +0000
Date: Sat, 2 Jan 2027 18:52:19 +0800
From: Peng Fan <peng.fan@oss.nxp.com>
To: Tom Rini <trini@konsulko.com>
Cc: u-boot@lists.u-boot-project.org, Zixian Zeng <sycamoremoon376@gmail.com>,
 Pablo Mazzini <pmazzini@gmail.com>,
 Arnaud Ferraris <arnaud.ferraris@collabora.com>
Subject: [GIT PULL] Please pull mmc-next-2027-01-02
Message-ID: <azjW45_uA2KPswGy@nxa18884-linux-1.ap.freescale.net>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-ClientProxiedBy: SG2PR04CA0204.apcprd04.prod.outlook.com
 (2603:1096:4:187::16) To AM8PR04MB7874.eurprd04.prod.outlook.com
 (2603:10a6:20b:24d::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|MRWPR04MB12046:EE_
X-MS-PublicTrafficType: Email
client-request-id: 3cc460b0-540a-4ce3-9f7a-7dbffbe4251a
request-id: 33063112-7ea4-4b62-31b0-08df68bf1582
X-MS-Office365-Filtering-Correlation-Id: 33063112-7ea4-4b62-31b0-08df68bf1582
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|19092799006|23010399003|366016|261223233116899003|18002099003|10067099003|261026140227099003|261022105027099003|261028144727099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: HYv0Oatluxut+WG9LF6Tn4JOMEpquS08r6oGt5waQmZff+ukGEsH15q9cx4cDDy5opkPH0QZT9oMq2VI3RBAxgLPmijSxN/r5qIhA8LfJ3XE7JwgWg2hivMnWEDEe5X64Ihef0EOC/KKj2Kbe84zoIF3ujwQWdHjAK9ZRztS/KrvR8aOAuDRF5IsvHD5Uh91j50uI6npdyKGoyH8YaYR3K84J+vH+D8zxgIQzZo13od4Kr6xQ0em1BWuCufxuA14PCJ+sbsYesSn0Zl/SoFyQwbXsv85gojWp2gUdJXfvBU/DvNG/JJB06q2ZhDu4RdVpdS2L+B355ID7yP6NFoprkFvGwm6NmfuZ53Q8rtxESohgiQBgM4lOM3zF6J+T3gKISNjfqac/HCXQ3uyrrRuys2ncxH1R0CqbIhoxIXOtgEYln6J29rSowLQL15apOrpo0lw+NoHzVrg4RFlleUBwA6MrXtaUUQjSm882RtaprzADwOnZO5soV0DQJZcmNavKk51UTfX5fJ6bndIvGl25VShro1doWi23n2fHWdIzJun4sSlzfLQiLv7vQllfoxhLKk2bDAJpKQN2qTLavAW+XQnB8oYiV6ZKaTM5oMOTnk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(19092799006)(23010399003)(366016)(261223233116899003)(18002099003)(10067099003)(261026140227099003)(261022105027099003)(261028144727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?3wtvuEgjfdpunauW3gzcodAtebC6o7btshH23IijlHSHHD4/35sJ3yMRVsOZ?=
 =?us-ascii?Q?yP9+BabHnP0hCCM+q5doGlsXOQ2DjeDQHjQmTk4rp/AdVKkDXEE/1LF68Jli?=
 =?us-ascii?Q?Y2oXkJyJ+J9+RKvZqZofw317A6Uj1oyneck8bhhzz/lfcWB9HJEa/0tuqfLR?=
 =?us-ascii?Q?D6Asrz9eUOIBWM0MZ6wzgJW88o4qXeuUyVhC0cwTF7YqFUT+n7PsnuCnXfAd?=
 =?us-ascii?Q?SDNwcmZk7n1jIwUQawdLJFBvpmoX3P6HEUuPJY2tvK0X6HNy5ZsA94HpEw5I?=
 =?us-ascii?Q?rgY+9tLH7abVSnJzqH2vWfOrY15R1WvY6rKU8ijEXstOm1sLJHWvSaguBaZt?=
 =?us-ascii?Q?swAxmHM7vWgbyXkhKtbRC7eikzD0KQIaej5MGI5JldOwPTg2txjMoYQSOx+3?=
 =?us-ascii?Q?SPyyWIk9OsjTUd074C9s4m0hYLhuwwWHQc3tKhO0aPZLeggXan2KSThwU4oN?=
 =?us-ascii?Q?5msOMiUuRsjFf90mvOWLNIEcuGpJe+f4IDrlIYKuGpEP3YTXshDghZC8LD/U?=
 =?us-ascii?Q?nfOjJoWI6riQml2OrCoEXIzc4rrh32tmtORnzXux+GZdHAYmDwA9ynnFcZf4?=
 =?us-ascii?Q?+WvHvIgvcr4gJGGm01kAZjHoG1WJ3PZ12qFeSqDnr3Pm1GFzFHH8mbwYEmjq?=
 =?us-ascii?Q?c4WL+7ob/mPuYqRbceoyEKXzDfGSiP4MQp2/SlPUWMeEuJcp0R3A2IUATO9c?=
 =?us-ascii?Q?K45sI8tV9XuuKHVdBB0itDuN1sghcCdo3mGvJFD7UiyqoVV4L7v9HK3UfQOZ?=
 =?us-ascii?Q?bJhCKGCmKqKw6fQFSkrzBrnwEhS5XWsLRBQYeMmMJ3CwVaWdyG2H9pYyeZIc?=
 =?us-ascii?Q?Pg/Bk5TVPi3dLV4QgWMyZkgYkQCreuafIgM4kM/97m0W+JQqkdZ04DLycvsK?=
 =?us-ascii?Q?x+gZTXL8e7g8sucr0Oq7zYf3kTTUZkb/7mRe0EQSTLvLdQm/2x+4yqH2b9Ly?=
 =?us-ascii?Q?0vD3PQU3oUuxvj3JohRqrfS8UYg1Cxb/gNNLHNyq3Z2S6YVmDW9IJLZlilvR?=
 =?us-ascii?Q?dUDTzNJqRLzF5XKb2w50ye/W5baJ0AYAKEc+Jp5BGxhwdXC3aYUOZ5U7mYic?=
 =?us-ascii?Q?05tB3KIvTPdcYOTSxe4L9cKkNFgs3BfozSjw29vMvslIEbtllw8erNuPWe1F?=
 =?us-ascii?Q?T40yfegDYbEl/+BiPTIUFU8/ewKwZOzIUD7OOO2izSGWMG7h8/anW1f/nmOr?=
 =?us-ascii?Q?1o6Hxqs7gTt/JnQi/3n+II0SEgODAI9ghlpxN1VBqWdHN7RcpTvbWZTtZEHT?=
 =?us-ascii?Q?SpWuMrA63Gp7RJqYgH4sQ7emZ3VQOnBVrOGmiqXCeqz1Ry5iSWInDmJi1Gwd?=
 =?us-ascii?Q?blwWfGrRrjS72gOlPrJPaU7gEs4j9eZp69nXW2SFy8tBDMAWHKxxoz0aOn3t?=
 =?us-ascii?Q?AegltHVCOkEik3EBfAy8XZXw2T8eRZ7RibfDoni5o2YpbynKJlRejvla4xRe?=
 =?us-ascii?Q?1k2/enJInQjcY+cQB/eFPJuHZ7svAVwOUj/unazq1L5zA26gqxGNP8exH1Hr?=
 =?us-ascii?Q?DKvt76Tkfzji5uNgkAkO0B3IBfLhOYG+xqL641DH2k5MWN4tvgO8EbE9fCPL?=
 =?us-ascii?Q?C3puEVIyCUbvQPilgQz6fNNsvAygAnZmHDaGsTVIRgWKwf0sNw+jBSosWzml?=
 =?us-ascii?Q?kFdccCp5+pksEHpdbdPhmVYIUwr7CBuOZnIb4M0aFaUYQQlRJbuMlBXMbSKF?=
 =?us-ascii?Q?AIKswHnirnl+BVRujl7Fd4VEIegY8fQBizGzYGG8119BGk64jVyPMFlIokja?=
 =?us-ascii?Q?Tg8KyM9EkIS5tYlEyGGsfanxCvBlVCeFdyvjibVjfL/AVLRZ/YZf?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 33063112-7ea4-4b62-31b0-08df68bf1582
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Jan 2027 10:56:42.0530 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: iCqABAuEnBpEo3L/aa7SP429A28KkVTrtKJzFzSF7o7aZRxj0nMFQ2yCdXqtrHgaqyOBuGKPd1I7tm9lvUdR40p6ppH2IW0KIpEaDFUlDYrNWPoPTiIDiWZM3F2MDneW
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MRWPR04MB12046
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tom,

Please pull mmc-next-2027-01-02 for next

------------------------------------------------
Add PMIC for MediaTek's SPMI PMIF
Use FIFO mode in dw_mmc when no DWMCI_DMAIF_IDMA
Disable UHS for forced non-UHS speed modes
------------------------------------------------

CI: https://git.u-boot-project.org/u-boot/custodians/u-boot-mmc/-/pipelines/2675

Thanks
Peng

The following changes since commit 5f65eaeecaa39006fb343c345d121f6ab182a26a:

  Subtree merge tag 'v7.4-dts' of dts repo [1] into dts/upstream (2027-01-01 10:52:48 -0600)

are available in the Git repository at:

  https://git.u-boot-project.org/u-boot/custodians/u-boot-mmc.git tags/mmc-next-2027-01-02

for you to fetch changes up to b04230bd243222f21b913ecfc96eb4ab9c43e7ce:

  mmc: core: disable UHS for forced non-UHS speed modes (2027-01-02 16:43:55 +0800)

----------------------------------------------------------------
Arnaud Ferraris (2):
      drivers: spmi: add driver for MediaTek's SPMI PMIF
      drivers: power: pmic: add driver for MediaTek PMICs over SPMI

Pablo Mazzini (1):
      mmc: dw_mmc: Use FIFO mode without an internal DMA controller

Zixian Zeng (1):
      mmc: core: disable UHS for forced non-UHS speed modes

 drivers/mmc/dw_mmc.c          |   8 +-
 drivers/mmc/mmc.c             |  54 +++----
 drivers/power/pmic/Kconfig    |   7 +
 drivers/power/pmic/Makefile   |   1 +
 drivers/power/pmic/mtk-spmi.c |  92 ++++++++++++
 drivers/spmi/Kconfig          |   9 ++
 drivers/spmi/Makefile         |   1 +
 drivers/spmi/spmi-mtk-pmif.c  | 324 ++++++++++++++++++++++++++++++++++++++++++
 include/dwmmc.h               |   8 ++
 9 files changed, 476 insertions(+), 28 deletions(-)
 create mode 100644 drivers/power/pmic/mtk-spmi.c
 create mode 100644 drivers/spmi/spmi-mtk-pmif.c
