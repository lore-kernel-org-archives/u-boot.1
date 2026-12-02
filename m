Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B15E606A31A
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 03:25:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=SH62a3Th;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=BRMbfGCX
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 36301605E3;
	Wed,  2 Dec 2026 03:25:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HRg7i-zpHWp1; Wed,  2 Dec 2026 03:25:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 86C98606DA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796181901;
	b=q6Gw1aQ9pH7LjF2fJzqybVz2sN+op2ylucTBlsYa7KqH2R/Y4aIBd8hGv4cUemH1ZE1o
	 UVh8TL+gCkNTrTuXnl/VigVfIH7oNHed+JgSIQnZN/FFy3JA4aBXfl3w8XErWGvPI3SCT
	 kky1SNA9tfzAVc5y4DCZ5Wnb7obiU4o11EdtU9W0T1/D0IJ54F6WDpTXr9ZrgD9sFTNoE
	 EYgRvcrt3fg3GxWWsXFaVuYtv2CfUpMUP6CNfsNrraHM7ihj7sgM6ubcG7pUjHb0BKoLk
	 S507oa5A5ozlbc/F/eXXXrsrREO7zI1o+E/qh72whMiLDa0HGvJe8zmmooRvWO4LPFA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796181901;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=ptCqIZHWPa5/NxfX/ELsW1IiF8Nc1ChyDhXyEifvvf4=;
	b=W4VVrX3leGV0fTq3+D+5uc+y+aIgtp62MGkH7pIVExArwmTIoTb0K18ncX9Y4XV5zX6w
	 v5cqCzrlEpU9ecsdvNHVXtOjI22NAID1NLUrXTCc0qHPjYLSM5IejBpk9lfCZSpTDVEcF
	 lElyHiwDOKSgSP50z1w0bYEvBULBmJGcrvEtT/doiuss9+hVBQhUOSLR4G96RKrq7ogQm
	 BcAfrkbLDFxomH9d4UkXWw5zkgsL+z3cYTsMXXTzYwTIPHDw0J0MSP960jEpQF09vr+gK
	 TNN7T2oapTbjDG+npy/vn9ZA5OcXSpE6V747F9HfyD0Fa+smG+gx7MD5cYtP+AxHDBg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796181901;
	bh=ptCqIZHWPa5/NxfX/ELsW1IiF8Nc1ChyDhXyEifvvf4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SH62a3ThMRgdmexfrlI0+Cp0tDJZmz3fIhfEcrUSaGjy+bPm3O1wr3kLeXu/eqwGD
	 6YF8djofTRWZlYpZAQem0sIbngjyX3o9PZJHIN2zjcMm7wqySV4y+2nUc5G16NEQaE
	 C+91M+krKhFFeQCLNlnAHjxiD6dz66vDVW/QfBb+m2aJSvABqgoJ0dVpNs0ekL0YEN
	 XmT/1qeO1JAeYFUWDk5wLhsZPJGNJWi/Mhkip8heWf9kZrr1O0B/lrYpNy+rutHYb4
	 Z0wWnHOX/J8bVgDNs3fQ8pg2G3Dv9/RPDRnPgJBMbzbjLKbAU7OGcI/57fWppPloLf
	 2edxlFjQoLMjA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 86C98606DA;
	Wed,  2 Dec 2026 03:25:01 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id A96DE2E4
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 03:24:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8F19F80FAB
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 03:24:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cIzV-9ZrfDP1 for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 03:24:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C978C80FAA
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
 header.s=selector2 header.b=BRMbfGCX
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c107::3])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C978C80FAA
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 03:24:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ptCqIZHWPa5/NxfX/ELsW1IiF8Nc1ChyDhXyEifvvf4=;
 b=BRMbfGCX+fO3wX0ucPDG2J6C7SZpsG86Ph4eYDVDas4SU5onqZwh0Z1NFR21ZSdZ7shMOHJgqUuAA/oDBXJ3ctVyB7gkIYEr0CISz4pVf1/iY8OIsOQb1PwXeXaJh0LUSFMXubkum6lDDWXlrnVWKjzxa5BLeNz7pO+ghUJ9dh3E7P/cihGDz72d8ryWeRCXu2xiSf7JpuC88o1d7yecy6ceVlTR/vJ/8mA+X5lbAYHbGIJMxPFaaww5iZFoyqIRC7QVYpxnDKKcp631n/CL0gEGx8l22gFWIGUOSoc4RDTkihN+kpdquuavz+zBRFjkPgtYiUVDufTQgziiy4a60A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from PH7PR03MB7063.namprd03.prod.outlook.com (2603:10b6:510:2a4::6)
 by IA3PR03MB8022.namprd03.prod.outlook.com (2603:10b6:208:508::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 03:24:51 +0000
Received: from PH7PR03MB7063.namprd03.prod.outlook.com
 ([fe80::f6cf:4203:1cbc:cd21]) by PH7PR03MB7063.namprd03.prod.outlook.com
 ([fe80::f6cf:4203:1cbc:cd21%4]) with mapi id 15.21.0662.012; Wed, 2 Dec 2026
 03:24:51 +0000
From: alif.zakuan.yuslaimi@altera.com
To: U-Boot Mailing List <u-boot@lists.u-boot-project.org>
Cc: Marek Vasut <marek.vasut+socfpga@mailbox.org>,
 Simon Goldschmidt <simon.k.r.goldschmidt@gmail.com>,
 Tien Fong Chee <tien.fong.chee@altera.com>, Tom Rini <trini@konsulko.com>,
 Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>
Subject: [PATCH 1/2] MAINTAINERS: agilex-socdk: add myself as maintainer
Date: Wed,  2 Dec 2026 11:24:33 +0800
Message-ID: <20261202032434.9535-2-alif.zakuan.yuslaimi@altera.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261202032434.9535-1-alif.zakuan.yuslaimi@altera.com>
References: <20261202032434.9535-1-alif.zakuan.yuslaimi@altera.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR03CA0161.namprd03.prod.outlook.com
 (2603:10b6:a03:338::16) To PH7PR03MB7063.namprd03.prod.outlook.com
 (2603:10b6:510:2a4::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR03MB7063:EE_|IA3PR03MB8022:EE_
X-MS-Office365-Filtering-Correlation-Id: ecc353e7-9685-448c-49b7-08df5023d393
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|18002099003|22082099003|10067099003|56012099006|261028144727099003|261026140227099003|261102123227099003|261021121427099003|261022105027099003|261009223027099003|55112099003|11063799006;
X-Microsoft-Antispam-Message-Info: eoXPRKzQFFd9CvPKxlo6pN8MTlxFDX/85tmusWP48gcS5qWA3NYwjSNmuI55Ki3Aq7ccfVb+z+S2nXjC4smirbjBeowOPRdW9Jn2rAjiMFeF/wCsB77vOjeBZfPqnBmPB+j/Wjx4DeZJlG7rzX/mw72mNr2vb67lxZC6X4lnHX/XXZhhDi65aLj/Hvwm7rtfTZJkgMT3yq8S6YBK3NG1wv+gA8Yu5YGFRty4zOuo4o6hofNvsXEwu1T7UmnMLwCsBV9mO5jbIxXeHOjd7RYwcYFTECXzW3waxmregDmOQYNwZkjIhRw0u7xqB1JpmA+zPdPVIQAAppIYO+eoAQ6aR5yfNpIvyBMW+vtVRUqB8TZlC6m+MM2IIq7gwsO6KetRLB7RchBXLQ2l6pRPg55e676JabnMcrxH9TBFvzlHongBz1XMHUd2sYU/o3WvF7UIs5mJhWHrdeSTQbwjexfoynpJdoz7Kb30JUGNdeUUblFFun/3sGR4uYQQOO99Tt2EFxFU+fct6ZA88vwO/647zju89Edp6maoJgMbK9Im1hG9oDWWyeO3rVN6/2MLMx54RYhaPmSMA0P4GzQRS8r4rLgud41nwf6wX9Qw6ua4qQysgRqzulGGKtYG0pDk0Sv2EZqI2cewEKPpNGTqajUk6+7gRtmaydUKfcG2EW0fFWo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR03MB7063.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261102123227099003)(261021121427099003)(261022105027099003)(261009223027099003)(55112099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?IcTyeMjk4xSVdbTubzSF12goLSFYwi6R2ur4mwR+FEW1r/zJJr8l0JRWpeLc?=
 =?us-ascii?Q?FHYOHnX7xL4jagBSOVWDHNyEOtc3k+L0nx6TsHQatk+me5pshxBe1cdkYXBm?=
 =?us-ascii?Q?cHWNUObW3TUqwXT9zE0lFNZXGZc83bDLBkUj2ZDalJEJ9xrxk1eRCsM7AVAO?=
 =?us-ascii?Q?APus7UdcL97DwF/f3kO1pXl585g5Lr4NWFrrJCKuJdAx2laRcnbpN+TeD2An?=
 =?us-ascii?Q?3Wjs2keqWsYqPoZ3+8akMCkmxDCCS2SmoAWHQuVGkf6+70peyHhY3qsIIN6M?=
 =?us-ascii?Q?rhEcTOaqX9zgZm7VN9fVA18uhPPWxjgW67o8Ne/9LjoVD9yDDjencS/plTMY?=
 =?us-ascii?Q?95gYvNBfLrDoG/alIE38WPkp8ecPFQ4a7163hXUtRvLJ2ahYvNv2BD+UzkKh?=
 =?us-ascii?Q?fwMp4ov77Hgb6ym4cyopXvkt72JqOFFfyy31WXZUDOh74SvxHLwv8FZcRPhF?=
 =?us-ascii?Q?AWyE7Yp4O+TVgeBxtySuvCoVyUJjE6Mw/5U9V7nIMADgXKypxCDu+Wpvge4p?=
 =?us-ascii?Q?iAIEm6uOZb4ewtzE1B/4P+AFwrrIBA6LobhX3V2cBHAW8NsC3xXJuzT7WaYs?=
 =?us-ascii?Q?0IQ0vkLqULnMUBy3t1Q6M2R0j0WiDIG9lpLLMQ7Sb/Oktj0c2patc5DcO7Nq?=
 =?us-ascii?Q?t3QrHmuj1/osQRcvZmCy7+ms0Gk+BS0AiEi+GLstm1kMSwHXWSJ79SSZHiPc?=
 =?us-ascii?Q?tvMAkoHXdGxz17b62IEmm/y87rFbvOrR37uIG2iv7JVKhfblrXmflb1HCHA+?=
 =?us-ascii?Q?Thth/l1MxiCcIk3RrKa2UG7FR+xJI7b9I9ktni8LMp6V4Xg8Yy2LdadHzyec?=
 =?us-ascii?Q?gPmDHM6RKvnMch5oqslQiBi0h/jVqrYSzp9rBo8/aMILIXM/JhCEx/vh/L6H?=
 =?us-ascii?Q?1vN7YUjN7SrFqcaWjccrKMutLm7KGnW7ON9HXB3kPINBG6Phau5ADNUY+VaN?=
 =?us-ascii?Q?VYtuWPa/HLGofFdQG6lKHMoZSGliSr6c3+rTszwmOdBhp8wXZ3YdzUgQUdw1?=
 =?us-ascii?Q?R5dl2WOMsNQnylKLIm4vCH46iltuAIG9TKiVBXQ6VUEt/vJUv6b0uqgp+97u?=
 =?us-ascii?Q?3LAr+yWAh7NEzGhzsPM/rEta0t/AUOpGiREkXqvGabfVgi+p3gwnDy2T6Xbm?=
 =?us-ascii?Q?YtOume3LhTrhaGqxHc0GrRLkJ5V+5AsCc/NBhCXzyPvtYK9xwQ2PyPlrNpof?=
 =?us-ascii?Q?1SRNmYZf0XkwcMsbjzG5EeMZU4Jjm5soCCVq5J8ZfJQ5pLfKO2iqRWbF6xnl?=
 =?us-ascii?Q?OiZPtQk6UbMEWpRloon06ikyrtv4g8VbYa1cGqdg1Jr6BpjGcz6tlDc2jB/o?=
 =?us-ascii?Q?LC/Y+P2VSAMo4D/JSOjvxVFUlmPD92lv1oJlymFWAC/Sf3gCfK27Kp79MTaR?=
 =?us-ascii?Q?dkxvoeNqfQ8GRDhtWSzQgfeLCpDMQatB0R60G2Y2szM3AP5Gh19F4HFnH3xu?=
 =?us-ascii?Q?mWMjnK4miaoAsuzF62auOhvkSPeXq6GUB8CWL0C+Rzm2Ek6dcAm6Om1624vy?=
 =?us-ascii?Q?ODdvxolTmuuug5AJVClu8+IUXKlvTiO8qXn+cje+tfiCgOWdr13McOna0gic?=
 =?us-ascii?Q?nPr58xAP9CfejmD9Z+FFhoiz9tqduRQqciDciTDbzWSlyXohEV0Jop14u8Ci?=
 =?us-ascii?Q?D6c6B6UQgjkYxkjhOhzt/jO4/HKfsOB42pWsWthsTuwBKI005vwV87u+LoHl?=
 =?us-ascii?Q?484CUjhAxGFk8yA8HLC2+sStpLI3rL7WVWI2+gNyt5LVe6M9CHT/w3sI3569?=
 =?us-ascii?Q?uTBnT8/e2beadpjFdlMBPzl5Q9nRvCM=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ecc353e7-9685-448c-49b7-08df5023d393
X-MS-Exchange-CrossTenant-AuthSource: PH7PR03MB7063.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 03:24:51.6774 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Rw3gOm+5HA9Dm66Gv7xbBk4FzR//VgZzWrpDj7EsKIdGVoABiD0RMDU7klGgmOew9NnlIrua2LxyGWd6n0LJvQIGbPPhGrW1J8pHuaAmfXk=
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>

Add myself as a maintainer for the Agilex SoCDK board and the
VAB defconfig.

Signed-off-by: Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>
---
 board/intel/agilex-socdk/MAINTAINERS | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/board/intel/agilex-socdk/MAINTAINERS b/board/intel/agilex-socdk/MAINTAINERS
index a90e9e91bb5..6446f4d3db9 100644
--- a/board/intel/agilex-socdk/MAINTAINERS
+++ b/board/intel/agilex-socdk/MAINTAINERS
@@ -1,6 +1,7 @@
 SOCFPGA BOARD
 M:	Ley Foon Tan <ley.foon.tan@intel.com>
 M:	Chee Hong Ang <chee.hong.ang@intel.com>
+M:	Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>
 S:	Maintained
 F:	board/intel/agilex-socdk/
 F:	include/configs/socfpga_agilex_socdk.h
@@ -8,5 +9,6 @@ F:	configs/socfpga_agilex_defconfig
 
 SOCFPGA BOARD WITH VAB
 M:	Siew Chin Lim <elly.siew.chin.lim@intel.com>
+M:	Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>
 S:	Maintained
 F:	configs/socfpga_agilex_vab_defconfig
-- 
2.43.7

