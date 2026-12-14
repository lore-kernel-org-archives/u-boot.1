Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58813606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 03:34:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Jzm9Z5EL;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=j+w9v7lI
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 294FD406E4;
	Mon, 14 Dec 2026 03:34:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lahdE5g4EZZS; Mon, 14 Dec 2026 03:34:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4E2F6406F0
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797219268;
	b=sJLXtmmB36rSJTcvXynVWoac0pKgxrVZ3adRvac/5O0/UXD3aB5mDZab7aE6M91ZlRmO
	 jJa5IfF6tgBpMMeYIvKKPXUueQDgjR38Ra7v4Fhp1rO7jR+GmAPUsROzs6RDxrk3Rn5FI
	 JQ2OH40b1ui/j/aXpMkRm6MjHDuJ2K5msiLJHZuEbiNSMjoShgpNFL/LpMMKLxbMSw4cd
	 6B9E7XqHaEIgHlwLN3RicXo8UwjA3CS8R1IyPoeR1t8U5CUw+ajx0TzJbK5rCdVL/ap6d
	 Thj3BZVgxpqbIaFdaWT1UknThxZtR1hs2IMYVsPJvoax/Cowkw1SUn+4Moj6aZJjYsQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797219268;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 MIME-Version:X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:
	 client-request-id:request-id:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=6D1dx+nOjpWXnSeccAU//xnmI3UXdbGFm0kw5TAvnoE=;
	b=agrOZuOsGebVdC47fSvQ4Tk+iFYZyCM9J6Q6KVRX3alvJyOZbsV9HqrW69MVZBn4UMxs
	 UrHk+8de7NrijHtKCg/x2NkiKiyoi9OzvYxz/Oar1UaAGTS1hr1Ua4nXlrCGp6XQtAmEZ
	 bOQRUqaLjjsvhSCnI6QuDd6e7UeNzUp/VAfO/g0np/exd7SqVgozzAuWqL2A1WHsGZS+q
	 ManxpWd+3lFsKr10mT8x+Ut3G2t7wYXVTbFo0Gk0ck5keEwNOv8NexbXJW+RjMfrd1AhK
	 8PQw1AmCSKI6JauRN/PNGhFZQwx+O1I1YYLB72Qa66SdraV9iV9T4ZSvbfAU8PlO9SQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=fail header.from=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=j+w9v7lI;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797219268;
	bh=6D1dx+nOjpWXnSeccAU//xnmI3UXdbGFm0kw5TAvnoE=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Jzm9Z5ELb7pvPd4ZmPuCsyCm8cJ4Vv1vmihInRfy6Uwq9S8tqiHuQRCFwtl3fmC76
	 x4KRdUON46a+DjQ0VMvxO7TZExQs+OFDgSv75U9ezYf36NY5Umaf6+HGjoGdeMJ+Qy
	 SAMdzSpd7K7p5cuGf3Z/yfqcDxgY8lW3qhgkxDGKANWCtGx9SRBJyhlDOUY4FsODYP
	 0OYXUGz8h0FR0QuqHIs/FCUEvXz95yyeSL1zCQAZF2ZucR8sK1CuwC8KIIOYjpf2VW
	 a95twhnu2q0l5THqYMQAgYxt5auJrv+xaudXMosZ+YhItkXqjQSF7CclTZEcqzpjzx
	 hYx5QQ81KS/Zw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4E2F6406F0;
	Mon, 14 Dec 2026 03:34:28 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 5552E372
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 03:34:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5178C406F0
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 03:34:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZgSxOYAhdEFM for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 03:34:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org ED561406E4
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::1"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::1;
 helo=db3pr0202cu003.outbound.protection.outlook.com;
 envelope-from=ye.li@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com
 header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=j+w9v7lI
Received: from DB3PR0202CU003.outbound.protection.outlook.com
 (mail-northeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::1])
 by smtp4.osuosl.org (Postfix) with ESMTPS id ED561406E4
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 03:34:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6D1dx+nOjpWXnSeccAU//xnmI3UXdbGFm0kw5TAvnoE=;
 b=j+w9v7lI3MHPNCapuxsq3R6e/h9Dyw/t7R7kbNDzbOkhzDANrzqrDFTxksRO2VW09THqM9r8JaPu5qu2Kf9P1Q9R+VDlyjhtwIFy8YmaQ/cl/wMD4IyRZM3ZPa4GKhrJoh3O43w7WloW4hL5Nbv7C0Yu5ZmjaI3RQYhrgT2k42pm0fMxJqbwdRqnxgI1HTWBBtgRAXmJLXlphjOXkM+7BJOrvJ/stM8ItnByl4cEKNIYRXb5fmTqINL67Nu5Z6RFMwR1ulcezr6mEBcqvHaEpvgB5HkXrSnTOmNXtkjH7qEELxYK8Qi4idCrMsU1iRLp58yeGYlZfCS8Skjm2mz+nw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM0PR04MB5121.eurprd04.prod.outlook.com (2603:10a6:208:c1::16)
 by GV4PR04MB532485.eurprd04.prod.outlook.com with HTTP via P2P;
 Mon, 14 Dec 2026 03:34:19 +0000
Received: from AM0PR04MB5121.eurprd04.prod.outlook.com
 ([fe80::da59:a278:1b1a:4592]) by AM0PR04MB5121.eurprd04.prod.outlook.com
 ([fe80::da59:a278:1b1a:4592%5]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 03:34:18 +0000
From: ye.li@oss.nxp.com
To: festevam@gmail.com,
	u-boot@lists.u-boot-project.org,
	peng.fan@nxp.com
Cc: uboot-imx@nxp.com, alice.guo@nxp.com, ye.li@nxp.com, carlos.song@nxp.com
Subject: [PATCH v2 1/4] spi: fsl_lpspi: Add NXP LPSPI controller support
Date: Mon, 14 Dec 2026 11:39:31 +0800
Message-Id: <20261214033934.1632243-1-ye.li@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR02CA0127.apcprd02.prod.outlook.com
 (2603:1096:4:188::7) To AM0PR04MB5121.eurprd04.prod.outlook.com
 (2603:10a6:208:c1::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR04MB5121:EE_|GV4PR04MB532485:EE_
X-MS-PublicTrafficType: Email
client-request-id: 83cec333-2613-4854-bf7a-ed8ab321d752
request-id: f3992733-e721-4a5a-2250-08df599322a4
X-MS-Office365-Filtering-Correlation-Id: f3992733-e721-4a5a-2250-08df599322a4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|19092799006|1800799024|23010399003|366016|11063799006|56012099006|261009223027099003|18002099003|261028144727099003|261022105027099003|261102123227099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: iRaDxG8Dt/XHBBfhZlHDrcz7slof8sfYzF9avDrJn5RabGNEqMSnYHIL3NLkcNVrveUc2a2WnRTacxYDFO/TmQ+iuMActUnVzh9zUJEuSJtWQpxyYJ9V4nv96+dY7/3hLuwCydEFYp83qjojw5byI6t9mdTFknETRgtiz22B4yJM1eXU5QrnU0P12ryYPrvc7o1q3KyN4TyoqXjslq9tLbpfFnQAlGSOS4pY3gOejnADK5qWXSfcghLTegSVHLTexLPcSlkQuRlmbY1RdCUQt0UtvBKOMOC6VhA4PdsDygb1YXG1R6k2s1/1taZZYZC6B3YUVqK3kS3UM4tSQ7Sd7Z0oqosU0IKI89FNZNKAHd4b/lqAy+8dlt+z/CMtSKH8Ga3IKlhXfZBwgwgm0kUTYjoRdnYFcnyT2H/TC2q+afdDDHfYMXUtcXfEi0sKpqBYktsI4btmmPbvgigSBJdffCC2MuE9dVZoD6LT576Mv/QxYcrU7rZ6kiyxQUF4ahqvJFs/V0ofyoBy0pSNNL15tdc1oZ+7SNH2ymdS/0SVFKtt2EUA2eC2atG4nkrJaBnF4fKjfnOcvMQ9DXLp9p1NJhiBMpR8jjZZ3/Q0dRP3moCut/zXMR4AdANxrdRTDnskolkBe8PqMFv1hquizw22ubJBsP276U30j5tTEWhspwY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(19092799006)(1800799024)(23010399003)(366016)(11063799006)(56012099006)(261009223027099003)(18002099003)(261028144727099003)(261022105027099003)(261102123227099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?pWMXV2BwTcdwjFEAkUmsdObsIhzoCgLJsdKd3JqLrn26BJ0oFkT/3USpwsRx?=
 =?us-ascii?Q?zgxygXxJwfQmmT9FDG2/OQbJTDxpBLj6c72cFdWhAP0rAg5p9R8ia5qtGNxx?=
 =?us-ascii?Q?m3GFoB1hzKbjxSpWtgxb5FCV4NqXZN78A7NmEMoVB6O3jjiOhl94RKHyuxAs?=
 =?us-ascii?Q?tBxQExb8eBRS/rlPUajYYOQZ4987M/YGRpvA1uhxO3v3Zj0ltMt+xELxenMx?=
 =?us-ascii?Q?WuygzV/lS1OSQqpiy8lPvoT8LeS8X4Va0NLP0D/9rGm2fqOq7xSB6nm28G7g?=
 =?us-ascii?Q?H1YpwyXhOLg9KAgRrioAZiMvgybRmrn1MrHXjTUQiOl79PCh08ex9jC5Lm8P?=
 =?us-ascii?Q?xTgEludvcjdRi6/HYyemudh+2jfsXV3yYRpyYUAoDnO3CiB/zvJXyZXSsNpr?=
 =?us-ascii?Q?CR/qG+iGjGRPVzXsZYGSTd4n1Amv7jvCktJCUWYwuNZ67lqks7Y6Wq3FsrzK?=
 =?us-ascii?Q?9tpvTZx7LxVsxu1W361A23uLd7XOXA6DU3zQh31R/qluRxnAlGXnGkeWiK/q?=
 =?us-ascii?Q?eVcw43q+uC7ziOghUfVZ4m9yz4hPyzvTW7ZQPbSgOau7rsQD4LtlQVvxenm1?=
 =?us-ascii?Q?zAV39Tq4UO63SN47IUK6sbceDZ707mz4OliZbkE1Z3XydWD0d/c0Y3ZwI3go?=
 =?us-ascii?Q?nANO+t+t/zVfouCu51hqgcx/21sSDnZjL+geseLcyHfKzV+/MJJ+rXdwpVM+?=
 =?us-ascii?Q?7Jcie15bdODKWf/csd2DAxWTtOQoyTYA/kDgSWWvowFk09S9WS0exeY1RyDm?=
 =?us-ascii?Q?DjPvME68cYfTAfzZoYp8JiQtr0TS91y5gmPWOSJS0JUhCsfu3fxQABBx9b16?=
 =?us-ascii?Q?Dxns/VQ7T80D8e3YG0QNI7SqoERxIspl0wFWp11xOlNtOOpFZbaZSN4N8Nfw?=
 =?us-ascii?Q?e3oUbcd9E5yL6b1C2FpIPAq/iKA7nypB0IVVsgkUKcVDy1+uFwm/WJHYC7DP?=
 =?us-ascii?Q?BBLPZTvHpgNCXMGO+Cj3uc6zKxxKjJ+dFgL4bmKh1WRU2ObD3iziQfqoTBRV?=
 =?us-ascii?Q?lpFxTl/I3vhfTVqOpdTgxkgf9lrHfrMi6sFMLg94rkhCe7yLibHLkW8DifUp?=
 =?us-ascii?Q?0CuH7S4NRg4DxIgNmXcrYJ0bKETik2pfZEpe660/AJS5KZuxn5exSjpMtyyL?=
 =?us-ascii?Q?SaUEG0NY0swy8VuYsTOnbNWiwn2vaicY+Na4yJTKClkPlB9SMXgtJYmiaOLR?=
 =?us-ascii?Q?fRa6t37XJVig0FOBzmzWhSbHN7vefSImVg+T98sOjAuDAO81NVxNQydyGH7N?=
 =?us-ascii?Q?SX3Y3Pr5DhaLTdB/B16u11Eu4BxMTiqqmvtiB7A3y7QMWvubbcADl7SzGNku?=
 =?us-ascii?Q?Q375ORfBKbodz913ZCqeQ3vHmZv29QRy7pI5WY+KkShu3XUotnU0raiCGTo3?=
 =?us-ascii?Q?47FIiVwDNBzU+VgtjgRvNnqOAkA+Aq+hUsZ2QmaaHA5847nPlUq//MUoZZmz?=
 =?us-ascii?Q?opphE3BjarjyoX3DPr1cnLu87D4/Ze2pA08mxDIbY0TRK4m9F3lX7Mq8mfOn?=
 =?us-ascii?Q?4b/hFYEvlikUTbVVwd+vprtWdA1mAZHE9kEwlBzf7fmirZ7LYHi7UApWmese?=
 =?us-ascii?Q?TnamRabORPyH3rXV8eQDO8djrPTPOVXOd5zuP+ZWd6y9eDXg+jf0WkfmeXQP?=
 =?us-ascii?Q?8IBzOSYzKja51NklEjbrIBgcyoE7HslmHiiKvAUPkAtwLE6xYdRxVr4FDeCb?=
 =?us-ascii?Q?HiqBeK+SGfWTc0iZqsP57/Kd611VnYRCbVim1srEq/UYL+cSp0ftGygovjWk?=
 =?us-ascii?Q?8TCcP7re4cIaT6zcpKzKAHKWnj0Gctc=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f3992733-e721-4a5a-2250-08df599322a4
X-MS-Exchange-CrossTenant-AuthSource: AM0PR04MB5121.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 03:34:18.8958 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TFgI9tdPlXOfZ36iLIN0jmvtR5uI+E/7V1Depgzwhe+Fi7BLhDYCJL13MraSu5M0Pce0cEg/zooRYwlhtK5RsnKfZLl+qc9GrnRgomqXXs4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV4PR04MB532485
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Clark Wang <xiaoning.wang@nxp.com>

Add driver-model support for NXP LPSPI controllers.

Use GPIO chip selects and per/ipg clocks. Support polling transfers
with 8-, 16- and 32-bit words. Native chip selects and DMA are not
supported.

Signed-off-by: Clark Wang <xiaoning.wang@nxp.com>
Signed-off-by: Ye Li <ye.li@nxp.com>
---
Changes in v2:
 - None

 drivers/spi/Kconfig     |   9 +
 drivers/spi/Makefile    |   1 +
 drivers/spi/fsl_lpspi.c | 510 ++++++++++++++++++++++++++++++++++++++++
 drivers/spi/fsl_lpspi.h |  58 +++++
 4 files changed, 578 insertions(+)
 create mode 100644 drivers/spi/fsl_lpspi.c
 create mode 100644 drivers/spi/fsl_lpspi.h

diff --git a/drivers/spi/Kconfig b/drivers/spi/Kconfig
index 007ad5e7733..7bd0e7e3541 100644
--- a/drivers/spi/Kconfig
+++ b/drivers/spi/Kconfig
@@ -244,6 +244,15 @@ config FSL_DSPI
 	  this Freescale DSPI IP core. LS102xA and Colibri VF50/VF61 platforms
 	  use this driver.
 
+config FSL_LPSPI
+	bool "NXP LPSPI controller driver"
+	depends on CLK && DM_GPIO
+	help
+	  Enable the Low Power SPI controller found on NXP i.MX7ULP and
+	  i.MX8 SoCs. The driver supports polling transfers with 8-, 16-
+	  and 32-bit words. GPIO chip selects and the per and ipg clocks
+	  are required. Native chip selects and DMA are not supported.
+
 config FSL_QSPI
 	bool "Freescale QSPI driver"
 	select SPI_MEM
diff --git a/drivers/spi/Makefile b/drivers/spi/Makefile
index 13d9c5dce80..d31567db205 100644
--- a/drivers/spi/Makefile
+++ b/drivers/spi/Makefile
@@ -39,6 +39,7 @@ obj-$(CONFIG_$(PHASE_)DESIGNWARE_SPI) += designware_spi.o
 obj-$(CONFIG_EXYNOS_SPI) += exynos_spi.o
 obj-$(CONFIG_FSL_DSPI) += fsl_dspi.o
 obj-$(CONFIG_FSL_ESPI) += fsl_espi.o
+obj-$(CONFIG_FSL_LPSPI) += fsl_lpspi.o
 obj-$(CONFIG_SYNQUACER_SPI) += spi-synquacer.o
 obj-$(CONFIG_GXP_SPI) += gxp_spi.o
 obj-$(CONFIG_ICH_SPI) +=  ich.o
diff --git a/drivers/spi/fsl_lpspi.c b/drivers/spi/fsl_lpspi.c
new file mode 100644
index 00000000000..7dff64cafad
--- /dev/null
+++ b/drivers/spi/fsl_lpspi.c
@@ -0,0 +1,510 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * NXP LPSPI controller driver
+ *
+ * Copyright 2020, 2026 NXP
+ * Author: Clark Wang <xiaoning.wang@nxp.com>
+ */
+
+#include <clk.h>
+#include <dm.h>
+#include <spi.h>
+#include <asm/gpio.h>
+#include <asm/io.h>
+#include <asm/unaligned.h>
+#include <dm/device_compat.h>
+#include <linux/bitfield.h>
+#include <linux/err.h>
+#include <linux/iopoll.h>
+#include <linux/math64.h>
+#include "fsl_lpspi.h"
+
+check_member(fsl_lpspi_regs, cr, 0x10);
+check_member(fsl_lpspi_regs, ccr, 0x40);
+check_member(fsl_lpspi_regs, fcr, 0x58);
+check_member(fsl_lpspi_regs, tcr, 0x60);
+check_member(fsl_lpspi_regs, rdr, 0x74);
+
+#define LPSPI_MAX_CS		4
+#define LPSPI_TIMEOUT_US	1000000
+
+struct fsl_lpspi_priv {
+	struct fsl_lpspi_regs __iomem *regs;
+	struct clk *per_clk;
+	struct clk *ipg_clk;
+	struct gpio_desc cs_gpios[LPSPI_MAX_CS];
+	unsigned int num_cs;
+	unsigned int fifolen;
+	unsigned int prescale;
+	unsigned int wordlen;
+	unsigned int mode;
+	unsigned long timeout_us;
+	int active_cs;
+	bool needs_reset;
+	u32 ccr;
+};
+
+static void fsl_lpspi_reset(struct fsl_lpspi_priv *priv)
+{
+	writel(LPSPI_CR_RTF | LPSPI_CR_RRF, &priv->regs->cr);
+	writel(LPSPI_SR_CLEAR, &priv->regs->sr);
+}
+
+static int fsl_lpspi_set_speed(struct udevice *bus, unsigned int speed)
+{
+	struct fsl_lpspi_priv *priv = dev_get_priv(bus);
+	unsigned long rate;
+	unsigned int prescale;
+	u64 divisor, div, timeout;
+	u32 ccr;
+
+	if (!speed)
+		return -EINVAL;
+
+	rate = clk_get_rate(priv->per_clk);
+	if (IS_ERR_VALUE(rate))
+		return (long)rate;
+	if (!rate)
+		return -EINVAL;
+
+	/* SCK = input clock / (2^prescale * (SCKDIV + 2)). */
+	for (prescale = 0; prescale < 8; prescale++) {
+		divisor = (u64)speed << prescale;
+		div = div64_u64(rate, divisor);
+		if (div * divisor < rate)
+			div++;
+		div = max(div, 2ULL);
+		if (div <= 257)
+			break;
+	}
+	if (prescale == 8)
+		return -EINVAL;
+
+	div -= 2;
+	ccr = FIELD_PREP(LPSPI_CCR_SCKDIV, div) |
+	      FIELD_PREP(LPSPI_CCR_DBT, div) |
+	      FIELD_PREP(LPSPI_CCR_PCSSCK, div / 2);
+	if (priv->active_cs >= 0 &&
+	    (priv->prescale != prescale || priv->ccr != ccr))
+		return -EBUSY;
+
+	priv->prescale = prescale;
+	priv->ccr = ccr;
+	/* Allow twice the wire time of a 32-bit word, even at low clocks. */
+	timeout = div64_u64(64000000ULL * ((div + 2) << prescale), rate) + 1000;
+	priv->timeout_us = max_t(u64, LPSPI_TIMEOUT_US, timeout);
+
+	return 0;
+}
+
+static int fsl_lpspi_set_mode(struct udevice *bus, unsigned int mode)
+{
+	struct fsl_lpspi_priv *priv = dev_get_priv(bus);
+
+	if (mode & ~(SPI_CPOL | SPI_CPHA | SPI_CS_HIGH | SPI_NO_RX | SPI_NO_TX))
+		return -EINVAL;
+
+	if (priv->active_cs >= 0 && priv->mode != mode)
+		return -EBUSY;
+
+	priv->mode = mode;
+
+	return 0;
+}
+
+static int fsl_lpspi_set_wordlen(struct udevice *dev, unsigned int wordlen)
+{
+	struct fsl_lpspi_priv *priv = dev_get_priv(dev->parent);
+	struct spi_slave *slave = dev_get_parent_priv(dev);
+
+	if (wordlen != 8 && wordlen != 16 && wordlen != 32)
+		return -EINVAL;
+
+	if (priv->active_cs >= 0 && priv->wordlen != wordlen)
+		return -EBUSY;
+
+	priv->wordlen = wordlen;
+	slave->wordlen = wordlen;
+
+	return 0;
+}
+
+static void fsl_lpspi_config(struct fsl_lpspi_priv *priv, unsigned int cs)
+{
+	u32 tcr;
+
+	fsl_lpspi_reset(priv);
+	/* Allow the controller to stall while the FIFOs are serviced. */
+	writel(LPSPI_CFGR1_MASTER, &priv->regs->cfgr1);
+	writel(priv->ccr, &priv->regs->ccr);
+	writel(0, &priv->regs->fcr);
+
+	tcr = FIELD_PREP(LPSPI_TCR_FRAMESZ, priv->wordlen - 1) |
+	      FIELD_PREP(LPSPI_TCR_PRESCALE, priv->prescale) |
+	      FIELD_PREP(LPSPI_TCR_PCS, cs);
+	if (priv->mode & SPI_CPHA)
+		tcr |= LPSPI_TCR_CPHA;
+	if (priv->mode & SPI_CPOL)
+		tcr |= LPSPI_TCR_CPOL;
+	writel(tcr, &priv->regs->tcr);
+}
+
+static int fsl_lpspi_claim_bus(struct udevice *dev)
+{
+	struct fsl_lpspi_priv *priv = dev_get_priv(dev->parent);
+	struct dm_spi_slave_plat *plat = dev_get_parent_plat(dev);
+	struct spi_slave *slave = dev_get_parent_priv(dev);
+	unsigned long flags = GPIOD_IS_OUT;
+	unsigned int cs = plat->cs[0];
+	int ret;
+
+	if (cs >= LPSPI_MAX_CS || !dm_gpio_is_valid(&priv->cs_gpios[cs]))
+		return -EINVAL;
+
+	if (priv->active_cs >= 0 || priv->needs_reset)
+		return -EBUSY;
+
+	ret = fsl_lpspi_set_wordlen(dev, slave->wordlen ?: SPI_DEFAULT_WORDLEN);
+	if (ret)
+		return ret;
+
+	if (!(priv->mode & SPI_CS_HIGH))
+		flags |= GPIOD_ACTIVE_LOW;
+	ret = dm_gpio_clrset_flags(&priv->cs_gpios[cs],
+				   GPIOD_MASK_DIR | GPIOD_ACTIVE_LOW, flags);
+	if (ret)
+		return ret;
+
+	/* The SPI uclass has already supplied the requested speed and mode. */
+	fsl_lpspi_config(priv, cs);
+
+	return 0;
+}
+
+static int fsl_lpspi_release_bus(struct udevice *dev)
+{
+	struct fsl_lpspi_priv *priv = dev_get_priv(dev->parent);
+	struct dm_spi_slave_plat *plat = dev_get_parent_plat(dev);
+	unsigned int cs = plat->cs[0];
+	int ret;
+
+	if (cs >= LPSPI_MAX_CS || !dm_gpio_is_valid(&priv->cs_gpios[cs]))
+		return -EINVAL;
+	if (priv->active_cs >= 0 && priv->active_cs != (int)cs)
+		return -EBUSY;
+
+	ret = dm_gpio_set_value(&priv->cs_gpios[cs], 0);
+	if (ret) {
+		priv->active_cs = cs;
+		priv->needs_reset = true;
+		return ret;
+	}
+	priv->active_cs = -1;
+	priv->needs_reset = false;
+	fsl_lpspi_reset(priv);
+
+	return 0;
+}
+
+static void fsl_lpspi_write_word(struct fsl_lpspi_priv *priv, const void *buf)
+{
+	u32 val = 0;
+
+	if (buf) {
+		switch (priv->wordlen) {
+		case 8:
+			val = *(const u8 *)buf;
+			break;
+		case 16:
+			val = get_unaligned((const u16 *)buf);
+			break;
+		case 32:
+			val = get_unaligned((const u32 *)buf);
+			break;
+		}
+	}
+	writel(val, &priv->regs->tdr);
+}
+
+static void fsl_lpspi_read_word(struct fsl_lpspi_priv *priv, void *buf)
+{
+	u32 val = readl(&priv->regs->rdr);
+
+	if (!buf)
+		return;
+
+	switch (priv->wordlen) {
+	case 8:
+		*(u8 *)buf = val;
+		break;
+	case 16:
+		put_unaligned((u16)val, (u16 *)buf);
+		break;
+	case 32:
+		put_unaligned(val, (u32 *)buf);
+		break;
+	}
+}
+
+int fsl_lpspi_xfer_block(struct fsl_lpspi_priv *priv, unsigned int words,
+			 const u8 **tx, u8 **rx);
+
+/* Transfer at most one FIFO of data, draining RX even for TX-only transfers. */
+int fsl_lpspi_xfer_block(struct fsl_lpspi_priv *priv, unsigned int words,
+			 const u8 **tx, u8 **rx)
+{
+	unsigned int bytes = priv->wordlen / 8;
+	unsigned int i;
+	u32 status;
+	int ret;
+
+	for (i = 0; i < words; i++) {
+		fsl_lpspi_write_word(priv, *tx);
+		if (*tx)
+			*tx += bytes;
+	}
+
+	writel(readl(&priv->regs->tcr), &priv->regs->tcr);
+
+	for (i = 0; i < words; i++) {
+		ret = readl_poll_timeout(&priv->regs->fsr, status,
+					 status & LPSPI_FSR_RXCOUNT,
+					 priv->timeout_us);
+		if (ret)
+			return ret;
+
+		fsl_lpspi_read_word(priv, *rx);
+		if (*rx)
+			*rx += bytes;
+	}
+
+	status = readl(&priv->regs->sr);
+	if (status & (LPSPI_SR_TEF | LPSPI_SR_REF))
+		return -EIO;
+
+	return 0;
+}
+
+static int fsl_lpspi_xfer(struct udevice *dev, unsigned int bitlen,
+			  const void *dout, void *din, unsigned long flags)
+{
+	struct fsl_lpspi_priv *priv = dev_get_priv(dev->parent);
+	struct dm_spi_slave_plat *plat = dev_get_parent_plat(dev);
+	unsigned int cs = plat->cs[0];
+	unsigned int words, count;
+	const u8 *tx = dout;
+	u8 *rx = din;
+	u32 status;
+	int ret = 0;
+	int cs_ret;
+
+	if (cs >= LPSPI_MAX_CS || !dm_gpio_is_valid(&priv->cs_gpios[cs]))
+		return -EINVAL;
+	if (priv->active_cs >= 0 && priv->active_cs != (int)cs)
+		return -EBUSY;
+	/* Retry deselection before allowing transfers after a cleanup failure. */
+	if (priv->needs_reset) {
+		ret = -EIO;
+		goto out;
+	}
+	if (!priv->wordlen || bitlen % priv->wordlen) {
+		ret = -EINVAL;
+		goto out;
+	}
+
+	/* Do not disable or reconfigure the controller while CS is active. */
+	if (priv->active_cs < 0 && (bitlen || (flags & SPI_XFER_BEGIN))) {
+		fsl_lpspi_config(priv, cs);
+		writel(LPSPI_CR_MEN, &priv->regs->cr);
+	}
+
+	if (flags & SPI_XFER_BEGIN) {
+		priv->active_cs = cs;
+		ret = dm_gpio_set_value(&priv->cs_gpios[cs], 1);
+		if (ret)
+			goto out;
+	}
+	/* A zero-length transfer only changes chip-select state. */
+	if (!bitlen)
+		goto out;
+
+	words = bitlen / priv->wordlen;
+	while (words) {
+		count = min(words, priv->fifolen);
+		ret = fsl_lpspi_xfer_block(priv, count, &tx, &rx);
+		if (ret)
+			break;
+		words -= count;
+	}
+
+	/* Wait for the final trailing clock edge before deselecting the slave. */
+	if (!ret)
+		ret = readl_poll_timeout(&priv->regs->sr, status,
+					 !(status & LPSPI_SR_MBF), priv->timeout_us);
+	if (!ret && (status & (LPSPI_SR_TEF | LPSPI_SR_REF)))
+		ret = -EIO;
+
+out:
+	/* GPIO CS and the enabled controller survive continuation calls. */
+	if ((flags & SPI_XFER_END) || ret) {
+		cs_ret = dm_gpio_set_value(&priv->cs_gpios[cs], 0);
+		if (cs_ret) {
+			priv->active_cs = cs;
+			priv->needs_reset = true;
+		} else {
+			priv->active_cs = -1;
+			priv->needs_reset = false;
+			fsl_lpspi_reset(priv);
+		}
+		if (!ret)
+			ret = cs_ret;
+	}
+	if (ret)
+		dev_err(dev, "Transfer failed: %d\n", ret);
+
+	return ret;
+}
+
+static int fsl_lpspi_init_cs(struct udevice *bus)
+{
+	struct fsl_lpspi_priv *priv = dev_get_priv(bus);
+	unsigned long flags;
+	unsigned int i;
+	ofnode node;
+	u32 cs;
+	int ret;
+
+	/* Do not drive CS until the slave's polarity has been determined. */
+	ret = gpio_request_list_by_name(bus, "cs-gpios", priv->cs_gpios,
+					ARRAY_SIZE(priv->cs_gpios), GPIOD_IS_IN);
+	if (ret < 0)
+		return ret;
+	if (!ret)
+		return -EINVAL;
+	priv->num_cs = ret;
+
+	for (i = 0; i < priv->num_cs; i++) {
+		if (!dm_gpio_is_valid(&priv->cs_gpios[i]))
+			continue;
+
+		flags = GPIOD_IS_OUT | GPIOD_ACTIVE_LOW;
+		dev_for_each_subnode(node, bus) {
+			if (!ofnode_read_u32(node, "reg", &cs) && cs == i &&
+			    ofnode_read_bool(node, "spi-cs-high"))
+				flags &= ~GPIOD_ACTIVE_LOW;
+		}
+		ret = dm_gpio_clrset_flags(&priv->cs_gpios[i],
+					   GPIOD_MASK_DIR | GPIOD_ACTIVE_LOW, flags);
+		if (ret) {
+			gpio_free_list(bus, priv->cs_gpios, priv->num_cs);
+			return ret;
+		}
+	}
+
+	return 0;
+}
+
+static int fsl_lpspi_probe(struct udevice *bus)
+{
+	struct fsl_lpspi_priv *priv = dev_get_priv(bus);
+	unsigned int tx_depth, rx_depth;
+	u32 param;
+	int ret;
+
+	priv->active_cs = -1;
+	priv->regs = dev_read_addr_ptr(bus);
+	if (!priv->regs)
+		return -EINVAL;
+
+	priv->per_clk = devm_clk_get(bus, "per");
+	if (IS_ERR(priv->per_clk))
+		return PTR_ERR(priv->per_clk);
+	priv->ipg_clk = devm_clk_get(bus, "ipg");
+	if (IS_ERR(priv->ipg_clk))
+		return PTR_ERR(priv->ipg_clk);
+
+	ret = clk_enable(priv->per_clk);
+	if (ret)
+		return ret;
+	ret = clk_enable(priv->ipg_clk);
+	if (ret)
+		goto disable_per_clk;
+
+	writel(LPSPI_CR_RST, &priv->regs->cr);
+	writel(0, &priv->regs->cr);
+	writel(0, &priv->regs->ier);
+	writel(0, &priv->regs->der);
+	fsl_lpspi_reset(priv);
+
+	param = readl(&priv->regs->param);
+	tx_depth = FIELD_GET(LPSPI_PARAM_TXFIFO, param);
+	rx_depth = FIELD_GET(LPSPI_PARAM_RXFIFO, param);
+	/* FIFO counts are eight bits wide. */
+	if (tx_depth > 7 || rx_depth > 7) {
+		ret = -EINVAL;
+		goto disable_ipg_clk;
+	}
+	priv->fifolen = 1U << min(tx_depth, rx_depth);
+	priv->wordlen = SPI_DEFAULT_WORDLEN;
+
+	ret = fsl_lpspi_init_cs(bus);
+	if (ret)
+		goto disable_ipg_clk;
+
+	return 0;
+
+disable_ipg_clk:
+	clk_disable(priv->ipg_clk);
+disable_per_clk:
+	clk_disable(priv->per_clk);
+
+	return ret;
+}
+
+static int fsl_lpspi_remove(struct udevice *bus)
+{
+	struct fsl_lpspi_priv *priv = dev_get_priv(bus);
+	unsigned int i;
+	int ret = 0;
+	int err;
+
+	for (i = 0; i < priv->num_cs; i++) {
+		err = dm_gpio_set_value(&priv->cs_gpios[i], 0);
+		if (!ret)
+			ret = err;
+	}
+	if (ret) {
+		priv->needs_reset = true;
+		return ret;
+	}
+	fsl_lpspi_reset(priv);
+	gpio_free_list(bus, priv->cs_gpios, priv->num_cs);
+	clk_disable(priv->ipg_clk);
+	clk_disable(priv->per_clk);
+
+	return ret;
+}
+
+static const struct dm_spi_ops fsl_lpspi_ops = {
+	.claim_bus = fsl_lpspi_claim_bus,
+	.release_bus = fsl_lpspi_release_bus,
+	.xfer = fsl_lpspi_xfer,
+	.set_speed = fsl_lpspi_set_speed,
+	.set_mode = fsl_lpspi_set_mode,
+	.set_wordlen = fsl_lpspi_set_wordlen,
+};
+
+static const struct udevice_id fsl_lpspi_ids[] = {
+	{ .compatible = "fsl,imx7ulp-spi" },
+	{ }
+};
+
+U_BOOT_DRIVER(fsl_lpspi) = {
+	.name = "fsl_lpspi",
+	.id = UCLASS_SPI,
+	.of_match = fsl_lpspi_ids,
+	.ops = &fsl_lpspi_ops,
+	.priv_auto = sizeof(struct fsl_lpspi_priv),
+	.probe = fsl_lpspi_probe,
+	.remove = fsl_lpspi_remove,
+};
diff --git a/drivers/spi/fsl_lpspi.h b/drivers/spi/fsl_lpspi.h
new file mode 100644
index 00000000000..7f0e1b30626
--- /dev/null
+++ b/drivers/spi/fsl_lpspi.h
@@ -0,0 +1,58 @@
+/* SPDX-License-Identifier: GPL-2.0+ */
+/*
+ * NXP LPSPI register definitions
+ *
+ * Copyright 2020 NXP
+ */
+
+#ifndef _FSL_LPSPI_H_
+#define _FSL_LPSPI_H_
+
+#include <linux/bitops.h>
+#include <linux/types.h>
+
+struct fsl_lpspi_regs {
+	u32 verid;
+	u32 param;
+	u32 reserved0[2];
+	u32 cr;
+	u32 sr;
+	u32 ier;
+	u32 der;
+	u32 cfgr0;
+	u32 cfgr1;
+	u32 reserved1[6];
+	u32 ccr;
+	u32 reserved2[5];
+	u32 fcr;
+	u32 fsr;
+	u32 tcr;
+	u32 tdr;
+	u32 reserved3[2];
+	u32 rsr;
+	u32 rdr;
+};
+
+#define LPSPI_PARAM_TXFIFO	GENMASK(7, 0)
+#define LPSPI_PARAM_RXFIFO	GENMASK(15, 8)
+#define LPSPI_CR_MEN		BIT(0)
+#define LPSPI_CR_RST		BIT(1)
+#define LPSPI_CR_RTF		BIT(8)
+#define LPSPI_CR_RRF		BIT(9)
+#define LPSPI_SR_TEF		BIT(11)
+#define LPSPI_SR_REF		BIT(12)
+#define LPSPI_SR_MBF		BIT(24)
+#define LPSPI_SR_CLEAR		GENMASK(13, 8)
+#define LPSPI_CFGR1_MASTER	BIT(0)
+#define LPSPI_CCR_SCKDIV		GENMASK(7, 0)
+#define LPSPI_CCR_DBT		GENMASK(15, 8)
+#define LPSPI_CCR_PCSSCK		GENMASK(23, 16)
+#define LPSPI_FSR_TXCOUNT	GENMASK(7, 0)
+#define LPSPI_FSR_RXCOUNT	GENMASK(23, 16)
+#define LPSPI_TCR_FRAMESZ	GENMASK(11, 0)
+#define LPSPI_TCR_PCS		GENMASK(25, 24)
+#define LPSPI_TCR_PRESCALE	GENMASK(29, 27)
+#define LPSPI_TCR_CPHA		BIT(30)
+#define LPSPI_TCR_CPOL		BIT(31)
+
+#endif /* _FSL_LPSPI_H_ */
-- 
2.50.1

