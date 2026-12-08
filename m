Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D576606A32D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 09:02:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=J30V2BuI;
	dkim=pass (2048-bit key, unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256 header.s=selector1 header.b=lAM5nQs6
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 178CB60689;
	Tue,  8 Dec 2026 09:02:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Q7ecTMZ2gTQN; Tue,  8 Dec 2026 09:02:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3F8B86061C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796720567;
	b=gOJM8Nd6v2AsN48FfmTjbTdPZBA+andP4yqxCRlNIqBwIH9G00ggYhIt7u5aMeiDPNNk
	 iZIMS7ktUw2Js4HKWD9BRSnabzd+J43f2Js96C8Vvt6Ur5LF9l8nEp1twk6rfi/Q9rjRA
	 8hZ2LIYEsp28Koy6cj76Y0+MUDup/CEBsGZSD1HSeuhE85biYjk6yw0oBE8cewU8BRUEk
	 UWgEQfSa++Z7tu3bUG9XqfDX86erF7tSH3eC/g1x0t7gdZSECOQid4uo5t23FajBPPvli
	 mPZ54wfKGmQBUdxm3X8B5lOrbE3zxDEi9L+0biTeSBZxahHdOfHXsl0gZwfdp4jb7qw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796720567;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:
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
	bh=GaqAz/K3c2O8d/m3ypGm3r4WCxpPfQy8w4mnaRYgB6Q=;
	b=brGlbTcgrKHSIW0leh0h4c8Pq6Y848CPAeolH7cqbOo2GVf69206mN7NTdoc8kXfwq+K
	 ZCOSRJr18X7ZqOx9QipN7CPMcsCQLMWYn7LWtyGj/DPia3VWktuATpQ3tM2sMZEaX/vgH
	 ZN1RgM4WMPIF7g+Gr6qYm9NwymvtUySFE3HRfw9ozyitPMkhoXDS5zhS+CGVQkJKaL03i
	 uEpqVjjSiOU2hx34FRKBZO/JJkVn7Eka+uZ7GWi4uZ1ORezYhYnBezAmtkBj8AGKzyt+L
	 Z2ZiX2KFLxJCcerNO20IrFoTL2S82s4/lyG6Yravy6/o0fQx2rUuesZAcrv6va4CRXw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796720567;
	bh=GaqAz/K3c2O8d/m3ypGm3r4WCxpPfQy8w4mnaRYgB6Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=J30V2BuI/1FFFp2UvrHN4NWJlYhn5cRgI3eV3NNz1Bv/fX8eOgIgeAYj/h0O8lF+z
	 6kJMkQ+VPn7y1AxQqcHB/xiwgcgzdHiQQP3NOHqWN6HH2de/QFYpmtw0fLZUyupn+f
	 v+PVgO7NBXBXmt3nv/lYBwkKJYn3rbpAI8zy+u2pgcpp9Clq0zrBX7yMUaoCecTOkc
	 UWvQRE80TLh/atOWMpu6HWrv2wIZu/Y/uI0mQsqqz+MnUkghbCOrDYRMVYvwtBFmL4
	 +Omg+dLKFSfqH9BgZ+jux8b6J99QJMfTj0XZ0uBOOfr/CJvHxLmffYRbjB/5i0ard0
	 hNb7/MpBtpSNQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3F8B86061C;
	Tue,  8 Dec 2026 09:02:47 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id CCD482BD
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 09:00:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B1DB1400E5
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 09:00:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OecQn_2PYX9o for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 09:00:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org E9459400DB
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::3;
 helo=as8pr04cu009.outbound.protection.outlook.com;
 envelope-from=mikhail.kshevetskiy@genexis.eu; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=iopsys.eu
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256
 header.s=selector1 header.b=lAM5nQs6
Received: from AS8PR04CU009.outbound.protection.outlook.com
 (mail-westeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::3])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E9459400DB
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 09:00:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=iopsys.eu; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GaqAz/K3c2O8d/m3ypGm3r4WCxpPfQy8w4mnaRYgB6Q=;
 b=lAM5nQs6pH0X6L5lwXfuzzLtMun6B5AhpYAyGtAYjKY3NohmSALVY+2C/AlWb3SqfwXzeALd5LVL0JCh6aawGVneUdvP3n1kHJPm+VQuFTuw0XPXvTqMUjXlG7XYRzNxLqooPG44J9j4q6MfKF5eynpS+27gVFwmM3E8HmSFbJM5AHiYTUZZjVjQnM/rjJtRM6zlwc6ZXnec4O/BT/VP4dO2G/gInaeehwNTitnRCToT1/qlVj7vkScNCeuvepfa/09V4NAcKTS3+4YNp+Mb883rRHMANBvrLL3PQTpPt7jRwVi3B6sbZJdVEOdGx6nuXU1suV8pv+abtSJWSc+phQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=iopsys.eu;
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com (2603:10a6:10:49a::20)
 by AS4PR08MB7928.eurprd08.prod.outlook.com with HTTP via P2P;
 Tue, 8 Dec 2026 09:00:26 +0000
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc]) by DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc%3]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 09:00:26 +0000
From: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
To: Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 hristian Marangi <ansuelsmth@gmail.com>, u-boot@lists.u-boot-project.org
Cc: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
Subject: [PATCH 1/4] configs: airoha: an7583: enable position independent code
Date: Tue,  8 Dec 2026 12:00:09 +0300
Message-ID: <20261208090012.3602409-2-mikhail.kshevetskiy@iopsys.eu>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208090012.3602409-1-mikhail.kshevetskiy@iopsys.eu>
References: <20261208090012.3602409-1-mikhail.kshevetskiy@iopsys.eu>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: ZR2P278CA0041.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:910:47::10) To DU2PR08MB10037.eurprd08.prod.outlook.com
 (2603:10a6:10:49a::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DU2PR08MB10037:EE_|AS4PR08MB7928:EE_
X-MS-PublicTrafficType: Email
client-request-id: 8fb0a850-c0f6-40df-8f7a-03f5af2d9b2f
request-id: 495913ab-6f3a-475d-eda8-08df5509b306
X-MS-Office365-Filtering-Correlation-Id: 495913ab-6f3a-475d-eda8-08df5509b306
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|52116014|376014|1800799024|23010399003|366016|38350700014|10067099003|56012099006|261021121427099003|261102123227099003|261009223027099003|261028144727099003|261026140227099003|261022105027099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info: tOAIqv5XkVfu0+y8OfjJ0kIfYy+JzKEv2vaaNSmNdn3mv8/pWq4ucDu9zCIup7c/oaxWq4Wu3V6t+bs8VSuN6K5P3tGs4KEaibFUzSn/wk5d4w7uVneBmnhTBdGEWtdrgyeXKXY3fU+sU8Yyr8iSq3wxOTJKSgCPWcdGRGKnKYqciHfy7vlq8dw2mTMDfJk73UxRahEqLx+9P/5RThmuMrAd6mKKypz2KwFKPrGuosoJPiA4R+YQW60uXatB9krP0YB67mabF5BB08toplvxgopyPe2Ph81AGVicZHAyF73Rp9NnFnsGqFCeUnz48SdQCqnLT66/v3Z3j8ROfV8gGu/k9P5ISZI5WWlij8gysoxVqAG0VMczJO1XJEijlJgWCskMWHRWYw/1VzuSmcRtsQmDadFYoGZaqx2ZVFgit12sIfFjTLMl9IlRTUaYt+HdXYZzzjywYXJOtlqy99LZtVfDircVo09hGpFlnfJMOJjUmi/2lvmqme4YgnNdvEXI/exjeOvetJu46gbw25ahTDLqqi0Bmqv6jrDtNWHCMg3br4P2ihL1puSMNN5bEtMUCRiScouOuhLDtc1cmHV6rIeD6dBR7feMvRGKuVZyXGUNfsvyIoeUQZ/JLwt6kwRsBu6PTkg2EUKMlZIdtEqtnU18reViA4wBM1fPPucB+ctWtKI2xIC6kTren/0BK9DIzX0kOoyWBxpYBpgrdWguuQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(52116014)(376014)(1800799024)(23010399003)(366016)(38350700014)(10067099003)(56012099006)(261021121427099003)(261102123227099003)(261009223027099003)(261028144727099003)(261026140227099003)(261022105027099003)(22082099003)(18002099003)(11063799006);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?gyLQhU8JXbeIPPyrC8SuHprVSr/De6i2tolinqru8NzeP3tSY2uErUgiGTsb?=
 =?us-ascii?Q?dL6Zx2xZVeU3SwXKr/ikYL4z5Z7ch+wcJz37B5sSKhsl5GDfpvnx3RHP5J0O?=
 =?us-ascii?Q?pkDhbXWKo3/Inb79Ca5p+99n+6lojzAWgCZTyGeXlXY15Nq+sfvH5q15dyHg?=
 =?us-ascii?Q?6UlLGbY0VddLZjm8j0ZSeGh1DZdG+Gf/pahr8AFuoDo3RXKAlHKL+6DftaKk?=
 =?us-ascii?Q?Ot5w4Z8r11I5j9VnHfZvGAxruUmirWTfA4czYEQZc4XZdAJei+4Zt40Lg/Cs?=
 =?us-ascii?Q?X27Woaku+XTBHN8eybEzeE27ruO7M7wWLrmz1dd01mgTcyTwojVjuaMncl8J?=
 =?us-ascii?Q?ZBg0qid+/Sru16iDciLw5i5D1XBEOJMCA+1NBVVWYkWKxJOSeGeVO9JQUwAF?=
 =?us-ascii?Q?YXPHrsXjfZbw9CmwsEZMbusn8yqqpTMHLRhRR0lP28uXmTdKdeQZVp/9MmH0?=
 =?us-ascii?Q?rxZVS3uRbOXeuW42p88iAYPilqik7898dW8tXL0Y/b6QA16i6kHOGIIM2EZ8?=
 =?us-ascii?Q?SYhl9wo5zlrgI9BxvSEBJ4Zb3NJ/gJS+wAxRSYvevZ2hpaQDEt10CQD8DRz2?=
 =?us-ascii?Q?NtLjnH8lvCWsrkb78g/qfJXLGwHN5vE8OXtVoCnXcYx7sh/6QJH0nqDPbMPr?=
 =?us-ascii?Q?NxDCdsYng/tkKHmkA06OsG+nVx2cIdsBuN6VLNgguGDbj66Oe6DKCbc8Jgqf?=
 =?us-ascii?Q?GEqRmagFV4+6Gck/b0eQMH67dvLWaTJPadC05hivp+tc1ceDkErM5U2MUWOZ?=
 =?us-ascii?Q?Yy0zwvPW3g3IAQeOehGou2WINx+zFyJxSwLcI8G2ZkQ9cYDixBNUPuI1N0ns?=
 =?us-ascii?Q?924Ho+gZqC6+Qjra6m6Cqo4bhXt8w6SojJXzh7aGDxbsewAFfJjcEAXQJX/N?=
 =?us-ascii?Q?1sl1oCJcR4jgc+HvuK9hC26q29HNQUymourVDvyv2pjOj5JjfR9N+dBOPEPb?=
 =?us-ascii?Q?GVC8t2QVTgj+pphlxhpdcmhbB9K+yEW5IunVv+oXu5CQDkbEds28f+4DuoVA?=
 =?us-ascii?Q?wbvub+2rczuA39KosswqXY2w0D26gaXR63p9uyQ/1e30Kkf+gi77/zaqs0HF?=
 =?us-ascii?Q?PxDb7iYkhB7a6p1BqZp2p5vOwSVRFBIi/ytiCw0RL8E27/Ock8GzqfenGO0f?=
 =?us-ascii?Q?ZbTFV+BciGHVcEhx3nVHGJztARzH5Eg/DclVefilrpYX2PdLhTvgnCE067Zc?=
 =?us-ascii?Q?pN6H48QBWY+z6oDMrmOVfVh3Un+69ozu49QDtlrVw4z5unEDWsgfEBHz2mlg?=
 =?us-ascii?Q?kEigvnCDXaHJEAkozkMXDF10Src/KZpJLpiDK/bjbaD8qXFC3Lp33AIVRMtK?=
 =?us-ascii?Q?fGhLcnhJCBs2SLo+CR99lmuPQJXINsO3EeFzK/zjQp8VS8B5S1qlCQspiOsZ?=
 =?us-ascii?Q?PTfieOifmNlEp3v92aiBNMj0Ov53gnoQQxpsRFDoXUTYncNziZSwso/aU9Aw?=
 =?us-ascii?Q?UxZfYBlhFJVXUp3hNkTYmNvyY85PTjuvOkqhjzI5MKsntI9D/6tdZZp2j1RT?=
 =?us-ascii?Q?7adhHerAnUJcaK866fbs8zdlAT8P+8MhjBk3TTjB+Pvr7KMEZjq3DCaW3xmA?=
 =?us-ascii?Q?zT78wlHomHH4cqQfPP3wEX4ZUQ2nI4zi31ErD2JhXhJdytuP6+cmKFzTsCex?=
 =?us-ascii?Q?934yrqipAKhzdQ16i7W4ZnuYx6dwsppN5FzaMPIejbmlvMC3/+jGH8iz5iCo?=
 =?us-ascii?Q?kDY9wrusrPMUsiss4hWa37hrMz7hYMYsGjEi0eZVGmLKBvmGM2rbMzgES4kn?=
 =?us-ascii?Q?/doS2aMDeOUIBIRJ10KPp8TEn6iTp98=3D?=
X-OriginatorOrg: iopsys.eu
X-MS-Exchange-CrossTenant-Network-Message-Id: 495913ab-6f3a-475d-eda8-08df5509b306
X-MS-Exchange-CrossTenant-AuthSource: DU2PR08MB10037.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 09:00:25.9604 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8d891be1-7bce-4216-9a99-bee9de02ba58
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pxx/zHzWhhgQ6mD2R47ZJscH4cAbkfly6dcSoa4FTEcRT95ZVCtC5z9RFES1hXgoZF+cyT77vhJFlCAJQJSvl03pwC9VIP7IivmldTqwDkE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR08MB7928
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This enables U-Boot loading from any 4K aligned address.
It makes U-Boot debugging a bit simpler.

Signed-off-by: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
---
 configs/an7583_evb_defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/configs/an7583_evb_defconfig b/configs/an7583_evb_defconfig
index 8622f1f6606..c0b6f9fd01c 100644
--- a/configs/an7583_evb_defconfig
+++ b/configs/an7583_evb_defconfig
@@ -1,4 +1,5 @@
 CONFIG_ARM=y
+CONFIG_POSITION_INDEPENDENT=y
 CONFIG_ARCH_AIROHA=y
 CONFIG_TARGET_AN7583=y
 CONFIG_TEXT_BASE=0x81E00000
-- 
2.53.0

