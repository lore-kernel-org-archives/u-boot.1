Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5839F606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 09:02:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=U7VVRdTy;
	dkim=pass (2048-bit key, unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256 header.s=selector1 header.b=XxVe8V7x
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BEEBA80F48;
	Tue,  8 Dec 2026 09:02:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OLHKn9xaUVK0; Tue,  8 Dec 2026 09:02:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 05B9880DDA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796720562;
	b=ncZX9Fw6cPniS/ZlS8xuCu908fkpyMjZpz/n9q2AAwZ6Q0BxfBVg/Z7xvOItB+uXwa4h
	 lTX+874nImJD/2YmjjqkpWpYWO/f8WoZDGaqaE1xF0wjpuvRygwcCpKzJKOkYI8cFctg1
	 q0NoWecv4tJU80zJEJfXKL88AfJaVHkA+8gAW4lrgA9dU8EsykG/GI99Q0rCjJJVytdwd
	 J/cYDl5C23wbb2B+MIHp/iI+zhIO8eMX/WZ7hl45ujMaMidm6YCbwe73gQ1IE/SgiLM3t
	 wCvGQiqMJpgswyIdDcRvrfxSP9Tp69dwMWscfFA2JMYf7c2XjcGBgSxNf+NTBtAQ9cg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796720562;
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
	bh=GKaBC25PlvkK2Sy9a0b4/mZxgUp2fr8mGKYJ3bMbGEc=;
	b=qthHmUrGBER6GwiJZ2Vp3N2AdojeLF2fypaMFl5g+tY1cQpFE961iGoiMnYt6eIJrUad
	 mjnllHkFWcRMBzQqzlf06WqanXLfC49wh6ZuTyesbyzXGDtbTjvGHfwDZl2Ii0ZMkc4ZH
	 sTxN7jFsUD5xmQdnwfpLdFGE9at9RGbUXyPRcdbgcwVkQ1cxSQIv1nse6B0EEEeRPKPdn
	 gb8+U9DIHi7tzvAuxsybwngCfIELU+uHRAzrhNGftY/GciADbmEwIUM9OjXGhL5MVMEDK
	 GUN+MMjub/Rp0yO9UD9OenE2UKOCFhC3lrWS5BL+wcdnD0CnX4zaSPe0PzrUX74Dhkg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796720562;
	bh=GKaBC25PlvkK2Sy9a0b4/mZxgUp2fr8mGKYJ3bMbGEc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=U7VVRdTyUQEvREoHIhj9d1WV4tWgAAkUV2u+8JdzNRvNXcNqjrgOHQ301FRCWzMFi
	 pFqjDsq1/8jP4L/cZhlDHBssUPPqS6URDaLgCa8GxJ51mEq+BZ3JsDrIZloy7nf9G4
	 edGCPIQcF/kN0O7lk1WjsibgLZsHcgbK42+G0tTUEFbpVA8zn6zUnseDd5R7B59ZD+
	 0k+vcE+aRXsqw6mSKBRjkSbtxXLzYJ/LKspAM5QL0XjYXWF5rX7BQQiQQzzK4VeI1x
	 uyGFQ2zXHFjNne76Fn1dzjhdNaZbEshMp3YYDfsje58Bj1UQttoZp0y+zrUM/OM4rK
	 mZPJIdi7yXPAg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 05B9880DDA;
	Tue,  8 Dec 2026 09:02:42 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id E6FED95F
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 09:00:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D8A91606C9
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 09:00:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yeM6LkUruPFT for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 09:00:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 762AA6088B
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
 header.s=selector1 header.b=XxVe8V7x
Received: from DU2PR03CU002.outbound.protection.outlook.com
 (mail-northeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::3])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 762AA6088B
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 09:00:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=iopsys.eu; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GKaBC25PlvkK2Sy9a0b4/mZxgUp2fr8mGKYJ3bMbGEc=;
 b=XxVe8V7xTdktyvgWhDZkSrl9vK4nC/lLOsvI9R7v9pVFnmkG+xbITONYJIFdfO9J1dXBQSCh0AW+O6h/TBgN+Rb25h4xae3uiuw4ITetdaUxWQE6WN0NfqQNl62OEL/XIZphFYZrHWU6CAt35K/ImkPgMCgnaP0IDzGiY5BUfxfl8qvclGwX6TNNhuzV8tl5P3+Lr+upD94mVBz5tCGVnobrDCuTFYERJpdrlhEsc42K/Vs0EaFtb0bteGRhrFgoao257RKlvaJvSmINmWrFh6FkIHja8TsBMQM0GkqgwCpPfO7eOWCAbf6JWgMmPBg8OpSHJQ3JkeopsdLzB1vbLg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=iopsys.eu;
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com (2603:10a6:10:49a::20)
 by ZR6PR08MB377966.eurprd08.prod.outlook.com with HTTP via P2P;
 Tue, 8 Dec 2026 09:00:32 +0000
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc]) by DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc%3]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 09:00:32 +0000
From: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
To: Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 hristian Marangi <ansuelsmth@gmail.com>, u-boot@lists.u-boot-project.org
Cc: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
Subject: [PATCH 4/4] arm: dts: an7583: pon/eth pcs nodes should be disabled in
 the common dtsi file
Date: Tue,  8 Dec 2026 12:00:12 +0300
Message-ID: <20261208090012.3602409-5-mikhail.kshevetskiy@iopsys.eu>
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
X-MS-TrafficTypeDiagnostic: DU2PR08MB10037:EE_|ZR6PR08MB377966:EE_
X-MS-PublicTrafficType: Email
client-request-id: bbd7c0b5-bb40-4df3-b6ca-4e44b0b919f0
request-id: 495e9679-aed3-4fd0-9a34-08df5509b695
X-MS-Office365-Filtering-Correlation-Id: 495e9679-aed3-4fd0-9a34-08df5509b695
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|52116014|366016|23010399003|18002099003|22082099003|38350700014|10067099003|261102123227099003|56012099006|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: 8LUJ9+J9HJdux/dU6nkE0S7jRlW9O8KNLR9edDueSSj5wtDf1n07g93xpCB7gGBe7QmubrQgFqoOegMBAhCo8047/6wG4RBWPejaEmqKZfyuJ+3QKIfAtCgW43IMi8aqBMsbOxw5IIImeCAiVCDRg+XtvSVYvVY9Ow+vmUT55tEEAL4yQYbqLfAASTuVRKsVN8UYNBuDp62dYJfGKfBL3oAYJNMYit8ncPjVHAskpMjHUUUcz4hqU8xX/VbaNhNLbgsgK9mMeWQrOQIeI7CSKQ80Cegqq3v5C44LhlLBPCrlF2dFwPt85UC6TFqyRG8Q0/6N/2SfsMQk1tjBEmgFFQUx/N1H787MwLlDB7Kh+LHEtxRO4ttZBwZFIFsYU/QjURTu/agce+6ZpggCmlAph7tEjZs5y8wc47p8joLUzVn4qFp1k5JZXbaBgdqp5Vsi7B2QYxJh8FIc+5sDVxXVQ3FyN1wgvmkJF3YwtxO6PePdWptNg+4w3s1TFCPQaOK74mUL6xc/eQgGNNT6SogPErEa6UXtjRYxn6H2XfNoahFBarewXnjuqgTJCdH5tELEIswFl+5ToTuLyMjoihTgTablUOiw2X+yIc/TOCNtPhrdk1g2l+5eKaIXiAe4mk1tK+5h9FGsyFPPcHHTSQY6cw4yaC87/m3NbGiwcGGCcKlzGk3QJgAgU/vtGHSUYwIfdlZE0fEynzFc9LAjwxZ83Q==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(52116014)(366016)(23010399003)(18002099003)(22082099003)(38350700014)(10067099003)(261102123227099003)(56012099006)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?LSyS1IuhR9GWrwCqauulOvMcs5JEUC7GPR9UhpYya1b3okEeJQZvoBQ11Uzg?=
 =?us-ascii?Q?Fd+qHZ50wyXkdxbmTLMS3n3bK56vkvFffqy7miIW1kIjn0j5B4SDr0jVoi2n?=
 =?us-ascii?Q?mUGHwQY/gj0pNOD+0gkIdfgA/VBZ6qoOOAaOvBkCRIPH4fPsaEB9EloKyHxy?=
 =?us-ascii?Q?9fNrAmCHMiyr6JpznB4cvP/OmSlUJ5K2diBBZQbuwEu92MtuxRJHUNINZcgb?=
 =?us-ascii?Q?uRnc0R45TA1iD7smOTENvgQlf8czuRi1EQc/TgILp+G64bqh7gMLeiweg+AZ?=
 =?us-ascii?Q?wtWUZrMFHe6PMTNFmbYkHKtH8YUZwsPNL5nvN8ucZvEBnI7kRV3SeQZgUZCM?=
 =?us-ascii?Q?o52oteg+dyt/V1mnAIHYGEKPEOD9HeH/IZFlcdDSvYISoLg1QmOjwRCI9u55?=
 =?us-ascii?Q?13rjcezp16n07SkHFiG07vK95k6+oifyqAxJdg2HrOqe7W0GHDfHFUrAFfpn?=
 =?us-ascii?Q?6E9bmNplq802U+ed+Nd0Rymz5TYQydfFw96z6HVovLmk+Siv0Wuum07agz5r?=
 =?us-ascii?Q?lMWCd1zNZdeO1RwZxU4L40kJP0R4QhEJnFU0lZykFVo8kT+cSlNuEHeClkY2?=
 =?us-ascii?Q?DeP6EyzBX52AxXKNQt+rIu5Py6L2ZNho+6IzGyfVgUkYZ8WI8rKfVjJe+ukV?=
 =?us-ascii?Q?UeAefKxqrxRohFlbrSwRMoUXiyOWXw0eWyNOioGVbnZDRn7rRhA/6W62fWH/?=
 =?us-ascii?Q?vzqyGdMtsol7qFdQynHTLf6iAY88gs1W/lqNvawHo1wpQZWR92COVG1iuzlR?=
 =?us-ascii?Q?2M13uD9nTsbNGbvGmLTwyaIiNjoG0fYi6hrv6J/fgevtOQw7hmRhPuWMlcMK?=
 =?us-ascii?Q?AGC7ZQRPZRonS/aBtjpSbG2tjH4szW47qCg8c6ClaXlqcHFvidz0TlrhFtdu?=
 =?us-ascii?Q?8786fh30GFwq4f3XW77vlbFXtu7viksLDuCr2bQvugsJZq1ReO9UDq2xOnpa?=
 =?us-ascii?Q?AinonYZPMPVKXp3i7DytCcFzYs0YF8t8O2JXxfhG73mPO+jQvL9NGEhbDAuN?=
 =?us-ascii?Q?axBuhpTMKWTASNgVUGY8n+ZQzAm/k27Zz6S3eraRQzL+ZZvf5nFkKl39mFvM?=
 =?us-ascii?Q?j0e/9ykrDWglwFTwO24epjnhhDXw2ke6tazJ0PA6Q39nhSmsxBGIsz4hKVYE?=
 =?us-ascii?Q?j8qpUr1jAYWMtcEO+HYWZgVjlHZsGpc4AqD0Vii5EbLgGNRkeW5cVjHZXiPG?=
 =?us-ascii?Q?s4BdOE1vWQjypiMHXDIabmd2mTx73U5LVTA084Xf/iq3YnD+XNGDWcgsKou9?=
 =?us-ascii?Q?ShndUYOII3Gh7Z3z4oAl1T/Uep9gbWHvmAEryQ4E3/0AMx4v2wER4TDYhrNR?=
 =?us-ascii?Q?ayJTPweaQo/DMvylyAFBBdsf+3RTmpT2oviFJBvK2sKtw5TkWarabij7XLTU?=
 =?us-ascii?Q?nApbn+gwANpQ3HUgzahkDME692Gp7xEtRMhZ6E10PhupWnwV29aS685aIr5E?=
 =?us-ascii?Q?BSjnpdUpOqqNdPjMmN6XTzgBzm0W+EBgQCWGuq+A+b1MRSjI3Pvr+uKJXAWW?=
 =?us-ascii?Q?6kay0wTFfCXYSI8EOkkYIthnWpvwbeTw8/9C7P1bjieJ5V7ookJ6+e1JvlsJ?=
 =?us-ascii?Q?m8fNrp95x8mNjsuJIbanBnRk/xNG2Y2SqmJ8p0WqWG0x2WnVTzJfzbwm3/Zr?=
 =?us-ascii?Q?XGdelhsddcw/WgNXlLTFo0bKz+pgEL5yFxv3U3hMiXlMKzU5oJRelQKRcD4o?=
 =?us-ascii?Q?UKNShENbU5YkLPIxyodvwdSbgfMy1vSORfy/6gK+0UKJklOwiC8OgMX4Fu76?=
 =?us-ascii?Q?2suOFDY2McGFv8v+ZTtHr/hGdl2pJ6M=3D?=
X-OriginatorOrg: iopsys.eu
X-MS-Exchange-CrossTenant-Network-Message-Id: 495e9679-aed3-4fd0-9a34-08df5509b695
X-MS-Exchange-CrossTenant-AuthSource: DU2PR08MB10037.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 09:00:31.9439 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8d891be1-7bce-4216-9a99-bee9de02ba58
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Q67HUXD3F6KK5SXpOwQ5FUGP3tuOOxA+vSBwS+q3pXzZ4WbopHbHrImd8CWLvrUemY7sVPKkM0e1UJZ5Pi8Qn9y9AcQhteYiT85/37sJkoQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZR6PR08MB377966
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PCS nodes should not be enabled if PCS is not needed.
This fix disable PCS in common an7583.dtsi file and enable them in an7583-evb.dts

Signed-off-by: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
---
 arch/arm/dts/an7583-evb.dts | 8 ++++++++
 arch/arm/dts/an7583.dtsi    | 2 ++
 2 files changed, 10 insertions(+)

diff --git a/arch/arm/dts/an7583-evb.dts b/arch/arm/dts/an7583-evb.dts
index 714c90eadfe..db4ebc71320 100644
--- a/arch/arm/dts/an7583-evb.dts
+++ b/arch/arm/dts/an7583-evb.dts
@@ -70,6 +70,10 @@
 	status = "okay";
 };
 
+&pon_pcs {
+	status = "okay";
+};
+
 &gdm2 {
 	status = "okay";
 
@@ -77,6 +81,10 @@
 	phy-mode = "usxgmii";
 };
 
+&eth_pcs {
+	status = "okay";
+};
+
 &gdm3 {
 	status = "okay";
 
diff --git a/arch/arm/dts/an7583.dtsi b/arch/arm/dts/an7583.dtsi
index 31ccba8aeec..dc8174a23d0 100644
--- a/arch/arm/dts/an7583.dtsi
+++ b/arch/arm/dts/an7583.dtsi
@@ -166,6 +166,7 @@
 			reset-names = "mac", "phy", "xfi";
 
 			airoha,scu = <&scuclk>;
+			status = "disabled";
 		};
 
 		eth_pcs: pcs@1fa09000 {
@@ -187,6 +188,7 @@
 			reset-names = "mac", "phy";
 
 			airoha,scu = <&scuclk>;
+			status = "disabled";
 		};
 
 		eth: ethernet@1fb50000 {
-- 
2.53.0

