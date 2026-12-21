Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C4E8606A31A
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 02:41:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=s2AQaaTp;
	dkim=pass (2048-bit key, unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256 header.s=selector1 header.b=LTQ0MWM1
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CBCDD80BE6;
	Mon, 21 Dec 2026 02:41:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rOiqOQr4oTWr; Mon, 21 Dec 2026 02:41:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 15CC0809C2
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797820896;
	b=YcDLJsMBZpzsFsx8ouuEDgNwi/EINHFIS58m7/jqVu44oeD8pKf4Bub4X0s5j7BrPCPE
	 3ZbVjHOk45mT3tnXiC3ZUzBmGS6QOICo1MsqqGodVsgxT51jiTOwV6iw2KCkh7OKhbhTn
	 mFv63RN2lGgkzuApzumaYWWYabiH0pmQ2R3waCYKzYLUtdFLOrH2X+AGHs6LMRRAlR77P
	 oa3TGT7Pg873cGn+DDE5j0IwIUbWz2CbyY2Ncq+FlB2z7s+jug9qwxKg4XLj2YthpBmez
	 mjWHF6S3oi+0bGT2k9Kc7OW2nHJcwMicsMCuglSkLf4+LiIppELPNhzpjXQAfzEBdZA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797820896;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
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
	bh=mX6DdyQeueekRXPH41umAuelaW15dayiLgNeY0nNqHE=;
	b=gZbCFNHGctpI9NQK4y/20DTTp8nazslaJRIPbxApaKWuqE63ilGn1DvS1nfNpQJCuYSN
	 PMIv23y57LDP8UFpLNwELc60By9IUnzpUEl91Hi++GOvC+znssxqYOciRVvSMmXSVDuxj
	 9RCMD6xM2abfni7/Q0fZuywkImAcFk7FK75oixsn2WTV3qrVCWvJqeWP0M157Z4JaFawd
	 cdwvh+YuO0oWZe4vjwBNGGCutlLzr3fsQvLD8bTbyvk4BY5ETJRppQELLO1swZdYvFMiw
	 2HtJC2T7b0WFjj63UGf+oynskZt0TZPXCm5CcNkETssnXxQBmdcGU/4mOx5ugUzQ7HQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797820896;
	bh=mX6DdyQeueekRXPH41umAuelaW15dayiLgNeY0nNqHE=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=s2AQaaTpplhMhN72aIxZ4GH3SqCarxBIdjWM2Kl2c5hAHVPaIVPrIkOJXhXDmntPk
	 2Ne60ZXEHde6LSXYUvrWuy217kTB0mw6sCv3PDDtfYWMGpAbjWY4b9nfZhfLpoyEzs
	 9i6Uk7tvmVq7JFEZ/Y9wwwjFuxTRO5/jg2fLtsqOeOmw/Z/avmVP5EeA0k8jBSAIiu
	 bMzwdgmSrd0owBLrzLpOhJTnon0yjspAgYF1OGoI8xZRsID2uCdq5hPitziKuHN+bn
	 q+nRYIooEHqe8ayJmdMcPampCeSUkInyybdT0VwCoRkTdN9hFUuZCRdRIKHeWXj/q4
	 UUcpMMOrj2hJQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 15CC0809C2;
	Mon, 21 Dec 2026 02:41:36 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id BA3C92A8
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 02:41:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id AC63360622
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 02:41:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oP1x8IP8yFLA for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 02:41:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CAEFA605F4
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::3;
 helo=du2pr03cu002.outbound.protection.outlook.com;
 envelope-from=mikhail.kshevetskiy@genexis.eu; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=iopsys.eu
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256
 header.s=selector1 header.b=LTQ0MWM1
Received: from DU2PR03CU002.outbound.protection.outlook.com
 (mail-northeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::3])
 by smtp3.osuosl.org (Postfix) with ESMTPS id CAEFA605F4
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 02:41:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=iopsys.eu; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mX6DdyQeueekRXPH41umAuelaW15dayiLgNeY0nNqHE=;
 b=LTQ0MWM1aQLV74/398R7U1Uyr8qAWsnIn9qA0R4GZZ70Fu6cxD3SfffoLOE7hvzQGb7Tc+D2CDznITBlTb5d0Ix9CHqQShkjR7RAdd4ebW9mw5YYpd39ArtVxlrangIuIK5HDw/L22c2gTHCM+CpBQ9bvnR9vA2pDN7pYJMkv6iq+VQgP3QZIV0NKg709sWmTk0MsRHp6ZMlhNVEr7lphmG7EdYKh3p944z/BGZ2fNypbBo9o+omvaQZaVwy5c5p6iMcQCBLvDvim7xHKNGkRPT90j9nV8gHyjNipXXYHYQGfOFeLY/Uhwtlokzrokqp2GAGF/Adv1ifghSWoQnE2g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=iopsys.eu;
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com (2603:10a6:10:49a::20)
 by GVXPR08MB10987.eurprd08.prod.outlook.com with HTTP via P2P;
 Mon, 21 Dec 2026 02:41:22 +0000
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc]) by DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc%3]) with mapi id 15.21.0709.015; Mon, 21 Dec 2026
 02:41:22 +0000
From: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
To: Tom Rini <trini@konsulko.com>, Stefan Roese <stefan.roese@mailbox.org>,
 James Hilliard <james.hilliard1@gmail.com>,
 Johan Jonker <jbx6244@gmail.com>, Rasmus Villemoes <rv@rasmusvillemoes.dk>,
 Patrice Chotard <patrice.chotard@foss.st.com>,
 u-boot@lists.u-boot-project.org, Harald Leschner <picohari@googlemail.com>
Cc: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
Subject: [PATCH 0/7] add support of LWIP based web-console
Date: Mon, 21 Dec 2026 05:40:46 +0300
Message-ID: <20261221024114.1233525-1-mikhail.kshevetskiy@iopsys.eu>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: AM8P251CA0024.EURP251.PROD.OUTLOOK.COM
 (2603:10a6:20b:21b::29) To DU2PR08MB10037.eurprd08.prod.outlook.com
 (2603:10a6:10:49a::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DU2PR08MB10037:EE_|GVXPR08MB10987:EE_
X-MS-PublicTrafficType: Email
client-request-id: db5fae11-0712-4b71-af45-f4ac6fbbb809
request-id: 6b9cb6cf-7ef5-4e69-ecbf-08df5f0be60d
X-MS-Office365-Filtering-Correlation-Id: 6b9cb6cf-7ef5-4e69-ecbf-08df5f0be60d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|52116014|261022075727099003|261022105027099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261028144727099003|261102123227099003|38350700014|11063799006|56012099006|10067099003|18002099003|261009223027099003|3023799007;
X-Microsoft-Antispam-Message-Info: 6hyU3L3pKZlasl3CxVN3Ji9Y7/WIzld6RuRppSQh/S5be+JYlllOcVqi7TxOuGgPkrTtihfzg4FvOveLvMN/PA67pxIgbwsRIVVzLfzwxFsnlJk6DHAiRIHRLpJCCQiuPNdd6xngf83NMDAB0rJt3nh2e98CAkF4WNklgxgJEuvtPPqRSNxEygav9vrubqAlYIpLPRa4B7g+nN+TyCEkY4ER7f8/tp2/EOnY0SqrBZQwHLaAK2cupaoU23nNshjogV32riZYtTY5DcIFZWrK3hA5ni4ySY2F/vF8Cus3b6e+e5naqMZmT7fMoV/fsOkzydxocapdvFOUqTFqkyoMypRraLiojKMWY4bzKutwpvw5G8oVONdI2MGJMTEXYEVjED/NZgrbglPUhh9fhIWX4Nwi2/Y9cN2p3DonOYJc1nN758n3vCzC097YDt47ZFPGv+OxzcICmRM6dWSNH4T+x3JAQk+OqrCXAkOLMH9lNdKoLJvdzP7pVCPqwBbQYNCiNdjq1C5BpPjHl/qTgoqY6MGx8zPXH92QEGefX4wtxpfIKOik8aGiaW0fzIF2xycHUoGD4Dh7B7AsPzLxU2fMCquTYvWzqWli6Dapv0yUpkvtdkBbqu3v0xSzwr6L5TzsD1JizfF2q5q7JtCnYQObHsJdahJ77r+/wbEdhEh8ne3zSuNLoP+D3nzQk9470XjnIwlAna0OBTCGnoANhCbq3Q==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(52116014)(261022075727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261028144727099003)(261102123227099003)(38350700014)(11063799006)(56012099006)(10067099003)(18002099003)(261009223027099003)(3023799007);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?TsQVSpTbOiygBgmMpHmIQI4FRRr6gQBxD0tEqLoxgIcNRFlY/qVNF0Ac4oLp?=
 =?us-ascii?Q?3HVpE2nILkd7Hmz2z8qn/YBTzHBmYiQ46hlHhRUKtA3jW2P3kEMCiYBmA8je?=
 =?us-ascii?Q?rYivjGTH8dqJ47hEEqs1Y9eqevHgR3C8Hocbh4xC1hP1xE0aFOPbqeuxHMKG?=
 =?us-ascii?Q?xsUlKfFTFGNSheKNfT0kcoVEA4qPltpjU1ZTL/CwqSe1NHIOq1arEZncKBEB?=
 =?us-ascii?Q?WGVpf/5+TjxdTm5omZU0AE7tgeUyOMWx/JNdMe98al/+xwUSPPkw45plLz5l?=
 =?us-ascii?Q?ukplCN4Apm1UdIHATH/aFyu6nv5wpyxfED1iIqYy2nl7jGM2UDnA+mVMxVFo?=
 =?us-ascii?Q?fYX2/b4ciqb0NEOPs3yBc892a6WS7tnxT8Ykaj8KTIDNOyFyHUl/LOkYeJZS?=
 =?us-ascii?Q?snSizri5Nm87ExfNZA/IhSMGGfz3BKxXLsrJJLoJkc0ZQzy7mnA3cv5oLWb+?=
 =?us-ascii?Q?6KrlDMqRe//Q2sSE/h0ZH25/v0dxVhAKGdBSudq+DyMsxNLdWVic92U4J2zf?=
 =?us-ascii?Q?RsPcg2rzNMTIgyXhUcHSgRqKJF1swj1hvTEgM/OnyyoKDFvmPcg7zUyCNfev?=
 =?us-ascii?Q?Y+3DR9LufCLk4iOegID7clJc2HuEhqV8gNKSEc2SHn9XQrwCcFL3ZnDKZkts?=
 =?us-ascii?Q?NYMhY0Ptp/XoSa++bRtQvcCL/ojoLU/tgrK7f1kqso+3I8WLalYibECisExB?=
 =?us-ascii?Q?b9na0TU7/uAP21SelvqhKl+aKEdC1Zlpxh8pm6rrHM1RMwJekyIeRwmykVKV?=
 =?us-ascii?Q?lgYKKT1FtJqTxHFzd2mLvnnKQxQliuv8UIGbc+77ZkFbE1XPc9VBlMRsmS5k?=
 =?us-ascii?Q?lEv7F2XwNnvqysXIsBIsmZdapUJX86ULSHzw3QTfUSjISBjNWGKWs9AJ2j2M?=
 =?us-ascii?Q?uGyj29hpxLotDp7pllNk1lonWM4zURWAuW8V0wWxfDwKNXeyNvKsr6aHrgw7?=
 =?us-ascii?Q?duMBy7JoJ48uiXz1at4FDToYq9gxKdhLnXCU6ynu2TWN/g+xe/1OckNRJi3W?=
 =?us-ascii?Q?YL90xK3IsdRtwUEwHvyZLycj+d6CGWE8GRkj3YPyA2uujmBogvNijoya5LKq?=
 =?us-ascii?Q?DrFZyIdK/VT+QJyi7Iu5IhMt6+tEtyqzJUekVKKdY3WwRkLnq4ojiKBXBF6q?=
 =?us-ascii?Q?rYCyKRCi//jVi5OTT4jFCZ7+mBGjXdjNKNDWuI/QCAIu2U0QCBhvk/XaxeUl?=
 =?us-ascii?Q?wfclPgtTro7psf9jXY24jQGc9ud1e5/oBkz7CKkywTqDzv0kP1vIIcieJ+Y0?=
 =?us-ascii?Q?/mS/S01kH+Flx4kTMwmKXkr7qVklUwYpRSZBGyiSgXg6XCFQendigSINrKtT?=
 =?us-ascii?Q?teYYMaO53cvxcrX7AHMAwXLOCcac5WYFy/b7lX4Ro5MEVPiysWKy4f4WPRYS?=
 =?us-ascii?Q?hiwL8S2pQwqNIo1hMXYLvve5L/23CpNsQQAJCkLxzcb3HyV7LPfqaMLxMMoL?=
 =?us-ascii?Q?F1hiw3WiF/rzMTLmqin5SiPcrklfFmqFl0sCSHu9VGd6PmCuBiyuLLePza3e?=
 =?us-ascii?Q?9rS29jXUAecyBoNrLNE7bG85A+dyE/6ypRwmUB+nyk3xY2j47T9yb6B8+yTv?=
 =?us-ascii?Q?67Q3Cr4n52vIgLeWvnJuIVATB1ENlFQVjoftYOqDR4zkKglOn8OAf98LqyiG?=
 =?us-ascii?Q?Vlp9U5mtRT8hSxMR7hUnBEj7EJkbyyXnlu+SC9wLWLp6DXBDcD8NOqwJRZuc?=
 =?us-ascii?Q?E/lcJP2Ik5oqN5x8aMCkcWdtCiAGqeH+iwxSwBwiUy/FPKx4GwoiU+OuBV55?=
 =?us-ascii?Q?V90bkrckGVJNBP8ZOqMlIAq2vWxrwM8=3D?=
X-OriginatorOrg: iopsys.eu
X-MS-Exchange-CrossTenant-Network-Message-Id: 6b9cb6cf-7ef5-4e69-ecbf-08df5f0be60d
X-MS-Exchange-CrossTenant-AuthSource: DU2PR08MB10037.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 02:41:22.1570 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8d891be1-7bce-4216-9a99-bee9de02ba58
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4eSuaqVJgCFK70RhrENgjDIS0FegR2bEnUyEGupv+BXW/z1Vg0d/Tc1mKqBYGE05lTr9hLAeOqJa6SupFFLGT4f2Ypesj24vTqFsL1Bf51Q=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR08MB10987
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This patch series add a support of web-console, thus anybody
can connect to the board using a browser instead of bying
serial console adapter and installing tftpd server ;-)

This is mostly a toy, but it works! If it's usefull, I think,
we will be able to make it a real instrument. Comments and ideas
are wellcomed.

A bit of background:
 * Running in the background HTTPD server has started,
   So you may:
     - ping board outside or connect to it using a browser
     - run any command on the board, web-server will not
       be terminated
 * HTTPD server supports file uploading, so you may put
   files to the board using a browser
 * Web-console will transmit board stdout to the browser
   and put commands typed by the used to the board stdin

Mikhail Kshevetskiy (7):
  lwip: use ip/mask/gw from first iface if interface specific values is
    not set
  lwip: apps: fs: replace fs_ function name prefix with lwip_fs_ prefix
    to avoid conflicts with u-boot fs code
  lwip: apps: fs: allow override filesystem root
  lwip: apps: httpd: allow data transfers a bit smaller 10G
  lwip: apps: add support of httpd server
  lwip: apps: http: add websocket support
  cmd: add support of LWIP based web-console

 cmd/Kconfig                                   |  17 +
 cmd/lwip/Makefile                             |  21 +
 cmd/lwip/web-console-fs/400.html              |  28 +
 cmd/lwip/web-console-fs/404.html              |  28 +
 cmd/lwip/web-console-fs/index.html            |  17 +
 cmd/lwip/web-console-fs/upload_fail.html      |  28 +
 cmd/lwip/web-console-fs/upload_ok.html        |  28 +
 cmd/lwip/web-console-fs/web_console.shtml     | 205 ++++++
 cmd/lwip/web_console.c                        | 652 ++++++++++++++++++
 common/autoboot.c                             |   7 +
 common/console.c                              |  21 +
 common/cyclic.c                               |   3 +
 include/u-boot/schedule.h                     |   7 +
 lib/lwip/Makefile                             |   4 +
 lib/lwip/lwip/src/apps/http/base64.c          | 134 ++++
 lib/lwip/lwip/src/apps/http/base64.h          |  27 +
 lib/lwip/lwip/src/apps/http/fs.c              |  33 +-
 lib/lwip/lwip/src/apps/http/fsdata.c          |   5 +
 lib/lwip/lwip/src/apps/http/httpd.c           | 641 ++++++++++++++++-
 lib/lwip/lwip/src/core/def.c                  |  16 +-
 lib/lwip/lwip/src/include/lwip/apps/fs.h      |  30 +-
 lib/lwip/lwip/src/include/lwip/apps/httpd.h   |  51 +-
 .../lwip/src/include/lwip/apps/httpd_opts.h   |  28 +-
 lib/lwip/u-boot/lwipopts.h                    |  18 +
 net/lwip/Kconfig                              |  24 +
 net/lwip/net-lwip.c                           |   6 +
 26 files changed, 2014 insertions(+), 65 deletions(-)
 create mode 100644 cmd/lwip/web-console-fs/400.html
 create mode 100644 cmd/lwip/web-console-fs/404.html
 create mode 100644 cmd/lwip/web-console-fs/index.html
 create mode 100644 cmd/lwip/web-console-fs/upload_fail.html
 create mode 100644 cmd/lwip/web-console-fs/upload_ok.html
 create mode 100644 cmd/lwip/web-console-fs/web_console.shtml
 create mode 100644 cmd/lwip/web_console.c
 create mode 100644 lib/lwip/lwip/src/apps/http/base64.c
 create mode 100644 lib/lwip/lwip/src/apps/http/base64.h

-- 
2.53.0

